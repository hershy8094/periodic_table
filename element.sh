#!/bin/bash
if [[ ! $1 ]]
then
  echo 'Please provide an element as an argument.'
else
  PSQL='psql -U freecodecamp -d periodic_table -A -t -c'
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    NUM=$1
    NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number = $NUM")
    SYM=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $NUM")
  elif [[ $1 =~ ^[A-Z][a-z]?$ ]]
  then
    SYM=$1
    NUM=$($PSQL "SELECT atomic_number FROM elements WHERE symbol = '$SYM'")
    NAME=$($PSQL "SELECT name FROM elements WHERE symbol = '$SYM'")
  else
    NAME=$1
    NUM=$($PSQL "SELECT atomic_number FROM elements WHERE name = '$NAME'")
    SYM=$($PSQL "SELECT symbol FROM elements WHERE name = '$NAME'")
  fi
  echo $($PSQL "select * from elements join properties using (atomic_number) join types using (type_id) WHERE atomic_number = $NUM") | while IFS="|" read  G G SYM NAME MASS MELT BOIL TYPE
  do
    echo "The element with atomic number $NUM is $NAME ($SYM). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
  done
fi