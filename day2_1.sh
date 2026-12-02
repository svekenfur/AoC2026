#!/usr/bin/env  bash

# Adventure of code 2026
# Day 2, puzzle 1

#***********
# functions
#***********

# Check if owps position is out of bounds:
check_op () {
  if [[ "$op" -eq "${#owps[@]}" ]];
  then
    op=0
  fi
}

# Increment total distance and owps position:
incr() {
  ((td++))
  ((op++))
}

#***************
# End functions
#***************

# oowps -> order (of) waypoints
declare -a owps=(
  [0]="r"     # red
  [1]="o"     # orange
  [2]="y"     # yellow
  [3]="g"     # green
  [4]="b"     # blue
  [5]="v"     # violet
)

#**************************
# Get the route to follow:
#**************************
file=$1

# The route array:
declare -a route=()

# Pass the route character by character into the route array:
while read -r input;
do
  length=${#input}
  for (( i=0; i<length; i++));
  do
    route[$i]="${input:i:1}"
  done
done < "$file"

# Test: print route:
#for i in "${route[@]}";
#do
#  echo $i
#done

#***************************************
# Follow the route and count waypoints:
#***************************************
# op -> owps position
op=1
# td -> total distance
td=0
r_length="${#route[@]}"

for ((i=0; i < r_length; i++));
do
  while [ 1 ];
  do
    if [[ "${route[$i]}" == "${owps[$op]}" ]];
    then
      incr
      check_op
      break
    else
      incr
      check_op
    fi
  done
done

# Print the total distance:
echo "Total distance: $td"
