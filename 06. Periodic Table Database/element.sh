#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]; then
  echo "Please provide an element as an argument."
  exit 0
fi

if [[ $1 =~ ^[0-9]+$ ]]; then
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number = $1")
elif [[ ${#1} -le 2 ]]; then
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol = '$1'")
else
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name = '$1'")
fi

if [[ -z $ATOMIC_NUMBER ]]; then
  echo "I could not find that element in the database."
  exit 0
fi

INFO=$($PSQL "
  SELECT
    elements.atomic_number,
    elements.name,
    elements.symbol,
    properties.atomic_mass,
    properties.melting_point_celsius,
    properties.boiling_point_celsius,
    types.type
  FROM elements
  JOIN properties USING(atomic_number)
  JOIN types USING(type_id)
  WHERE elements.atomic_number = $ATOMIC_NUMBER
")

IFS='|' read ATOMIC_NUMBER NAME SYMBOL MASS MELTING_POINT BOILING_POINT TYPE <<< "$INFO"

echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
