#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]] 
then
  echo Please provide an element as an argument.
else 

if [[ $1 =~ ^[0-9]+$ ]]
then
NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number = $1")
fi

if [[ $NUMBER ]]
then 
NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number = $1")
SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $1")
MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $1")
MELT_PT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $1")
BOIL_PT=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $1")

echo "The element with atomic number $1 is $NAME ($SYMBOL). It's a nonmetal, with a mass of $MASS amu. $NAME has a melting point of $MELT_PT celsius and a boiling point of $BOIL_PT celsius."
fi

NUMBER2=$($PSQL "SELECT atomic_number from elements WHERE name = '$1'")
if [[ $NUMBER2 ]]
then 
NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number = $NUMBER2")
SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $NUMBER2")
MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $NUMBER2")
MELT_PT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $NUMBER2")
BOIL_PT=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $NUMBER2")

echo "The element with atomic number $NUMBER2 is $NAME ($SYMBOL). It's a nonmetal, with a mass of $MASS amu. $NAME has a melting point of $MELT_PT celsius and a boiling point of $BOIL_PT celsius."
fi

NUMBER3=$($PSQL "SELECT atomic_number from elements WHERE symbol = '$1'")

if [[ $NUMBER3 ]]
then 
NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number = $NUMBER3")
SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $NUMBER3")
MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $NUMBER3")
MELT_PT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $NUMBER3")
BOIL_PT=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $NUMBER3")

echo "The element with atomic number $NUMBER3 is $NAME ($SYMBOL). It's a nonmetal, with a mass of $MASS amu. $NAME has a melting point of $MELT_PT celsius and a boiling point of $BOIL_PT celsius."
fi

if [[ -z $NUMBER && -z $NUMBER2 && -z $NUMBER3 ]]
then
echo I could not find that element in the database.
fi

fi

