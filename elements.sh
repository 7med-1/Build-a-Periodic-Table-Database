#!/bin/bash

#psql connection
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

#check for argumaents
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi


#get from the sql database
ELEMENT=$($PSQL "
SELECT
  e.atomic_number || '|' ||
  e.name || '|' ||
  e.symbol || '|' ||
  t.type || '|' ||
  p.atomic_mass || '|' ||
  p.melting_point_celsius || '|' ||
  p.boiling_point_celsius
FROM elements e
JOIN properties p
  ON e.atomic_number = p.atomic_number
JOIN types t
  ON p.type_id = t.type_id
WHERE e.atomic_number::TEXT = '$1'
   OR e.symbol = '$1'
   OR e.name = '$1';
")
#we joined all the tables where the atome  we want is what are we searching  for


#test for database if it has the elemnts wanted
if [[ -z $ELEMENT ]]
then
  echo "I could not find that element in the database."
else
  IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING <<< "$ELEMENT"

  echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
fi
