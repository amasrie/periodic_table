#! /bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [ "$#" -eq 0 ]
then
  echo 'Please provide an element as an argument.'
else
  INFO=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements e INNER JOIN properties p USING(atomic_number) INNER JOIN types t USING(type_id) WHERE symbol = '$1' OR name = '$1' OR atomic_number::text = '$1';")
  if [[ -z $INFO ]]
  then
    echo "I could not find that element in the database."
  else
    echo "$INFO" | while IFS="|" read ATOMIC NAME SYMBOL TYPE MASS MELT BOIL 
    do
      echo "The element with atomic number $ATOMIC is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."  
    done
  fi
fi

