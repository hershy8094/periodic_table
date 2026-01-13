#!/bin/bash
if [[ ! $1 ]]
then
  echo 'Please provide an element as an argument.'
else
  PSQL='psql -U freecodecamp -d periodic_table -A -t -c'
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    NUM=$1
  elif [[ $1 =~ ^[A-Z][a-z]?$ ]]
  then
    NUM=$($PSQL "SELECT atomic_number FROM elements WHERE symbol = '$1'")
  else
    NUM=$($PSQL "SELECT atomic_number FROM elements WHERE name = '$1'")
  fi
  echo $($PSQL "SELECT * FROM elements JOIN properties USING (atomic_number) JOIN types USING (type_id) WHERE atomic_number = $NUM") | while IFS="|" read  G G SYM NAME MASS MELT BOIL TYPE
  do
  if [[ ! $MASS ]]
  then
    echo "I could not find that element in the database."
  else
    echo "The element with atomic number $NUM is $NAME ($SYM). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
  fi
  done
fi