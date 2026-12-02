#!/usr/bin/env  bash

# Adventure of code 2026
# Day 1, puzzle 1

file='real_input.txt'

declare -A id

# Read all the id's into an associative array
# and increment the values by one each time same id is read.
while read -r line;
do
  if [[ -z id["$line"] ]];
  then
    id["$line"]=1
  else
    ((id["$line"]++))
  fi
done < "$file"

# Test: print id's (the keys) and values:
#for keys in "${!id[@]}"
#do
#  echo "id: ${keys} = ${id[${keys}]}"
#done

# Pick the three id's with higest values:

declare -a the_three=()

for (( i=0 ; i<=2; i++ ));
do
  high=0
  high_key=""
  for keys in "${!id[@]}"
  do
    if [[ "${id[${keys}]}" -gt $high ]];
    then
      high="${id[${keys}]}"  
      high_key="${keys}"
    fi
  done
  the_three[$i]="$high_key"
  unset id["$high_key"]
done

# Test: print "the_three":
#echo "${the_three[@]}"

# Multiply "the_three"
total=1
for i in "${the_three[@]}"
do
  total=$((total * i ))
done

echo "Answer: $total"
