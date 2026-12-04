#!/usr/bin/env  bash

# Adventure of code 2026
# Day 3, puzzle 1

#************
# Functions:
#************

# Get y coordinate:
get_y() {
  y="${1#*:}"
  echo "$y"
}
# Get x coordinate:
get_x() {
  x="${1%:*}"
  echo "$x"
}

#********************************
# Read in the lines in an array:
#********************************

declare -a lines=()

# Number of columns:
run_once=0
noc=0

while read -r line;
do
  if [[ $run_once -eq 0 ]];
  then
    noc=${#line}
    run_once=1
  fi
  lines+=("$line")
done < "$1"

#**********************************************
# Get the coordinates for all pound character:
#**********************************************

line_num=0
col_num=0
declare -a xy=()
for i in "${lines[@]}";
do
  for ((j=0; j < noc; j++))
  do
    char="${i:j:1}"
    if [[ "$char" == '#' ]];
    then
      xy+=("${j}:${line_num}")
    fi
  done
  ((line_num++))
done

#********************
# Check for squares:
#********************
# Check for multiple '#' in line:

x1=x2=x3=x4=''
y1=y2=y3=y4=''
dist=0
num_sq=0
declare -a j_array=("${xy[@]}")

for i in "${xy[@]}";
do
  # Print a dot for every loop. Just to see that something is happening:
  echo -n "."
  # Split the first element in x and y:
  x1=$(get_x $i)
  y1=$(get_y $i)

  # Remove the first item in 'j_array':
  j_array=("${j_array[@]:1}")
  
  # Get the rest of the elemnts in the xy-array:
  for j in "${j_array[@]}"
  do
    # Is the element on the same line as x1?
    y2=$(get_y $j)
    if [[ $y2 -ne $y1 ]];
    then
      y2=''
      break
    else
      # Calculate the distance between x2 and x1:
      x2=$(get_x $j)
      dist=$((x2-x1))
    fi

    # Get the coordinates for x3, y3, x4 and y4:
    x3=$x1
    y3=$((y2+dist))
    x4=$x2
    y4=$y3
    xy3="${x3}:${y3}"
    xy4="${x4}:${y4}"
    
    # Check if xy3 and and xy4 exists in xy-array:
    xy3_exists=0
    xy4_exists=0
    for elem in "${xy[@]}";
    do
      if [[ "$elem" == "$xy3" ]];
      then
        xy3_exists=1
      elif [[ "$elem" == "$xy4" ]];
      then
        xy4_exists=1
      fi  
    done
    if [[ $xy3_exists -eq 1 && $xy4_exists -eq 1 ]];
    then
      ((num_sq++))
      xy3=xy4=''
    fi
  done
done

# Result:
echo ""
echo "Number of squares: $num_sq"
