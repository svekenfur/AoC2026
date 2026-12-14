#!/usr/bin/env  bash

# Adventure of code 2026
# Day 5, puzzle 1


declare -a buttons=()
button_line=""

# Get buttons to use:
while read -r line;
do
  button_line="$line"
done < "$1"

# Read the buttons into an array:
IFS=" "
read -ra buttons <<< "$button_line"

# Print buttons:
length="${#buttons[@]}"
for ((i=0; i < length; i++));
do
  echo "Button $(($i+1)) => ${buttons[$i]}"
done

# Trim the buttons:
declare -a tr_bs=()         # tr_bs = trimmed buttons.
for button in "${buttons[@]}";
do
  tr_bs+=("${button//[\[\]]/}")
done

# array for checking if the row sum already exists:
declare -a seen=()

# If no nuttons are pressed the result is zero.
seen+=("0")

# Initial sum=0

# Variable for the total sum (the answer): 
total_sum=0

# Have we ssen the sum before?
been_seen=0

#***********************************
# Functions:
#***********************************

button_arit() {
  local button=$1
  local sum=0
  local r_sum=$2      # r_sum - Restore sum:
  
  # Is button a digit [0-9]?
  if [[ "$button" == [[:digit:]] ]];
  then
    if [[ $r_sum -eq 0 ]];
    then
      sum="$button"
    else
      sum="${r_sum}${button}"
    fi
  # Is button *N?
  elif [[ "$button" == \*[[:digit:]] ]];
  then
    sum=$_r_sum
    digit="${button:1:1}"
    sum=$((r_sum * digit))
  elif [[ "$button" == \/[[:digit:]] ]];
  then
    sum=$r_sum
    digit="${button:1:1}"
    sum=$((r_sum / digit))
  elif [[ "$button" == [[:digit:]]-\>[[:digit:]] ]];
  then
    if [[ "$r_sum" == '' ]];
    then
      r_sum=0
    fi
    sum=$r_sum
    digit_1="${button:0:1}"
    digit_2="${button:3:1}"
    replace_length="${#sum}"
    temp_sum=''
    for ((j=0; j < replace_length; j++));
    do
      num="${sum:j:1}"
      if [[ $num -eq $digit_1 ]];
      then
        temp_sum="${temp_sum}${digit_2}"
      else
        temp_sum="${temp_sum}${num}"
      fi
    done
    sum=$temp_sum
  elif [[ "$button" == "oct" ]];
  then
    sum=$r_sum
    # Convert sum to octal:
    printf -v temp_sum '%o' "$sum"
    echo "$sum oktalt blir $temp_sum" >> oktalt.txt
    sum=$temp_sum
  elif [[ "$button" == "bksp" ]];
  then
    sum=$r_sum
    # Remove the last digit:
    sum=$((sum / 10))
  fi
  echo "$sum"
}

#***********************************
# END Functions:
#***********************************

#***********************************
# Level 1 (first button):
#***********************************

# Loop for button actions:
for l1_button in "${tr_bs[@]}";
do
  l1_sum=$sum
  l1_sum=$(button_arit "$l1_button" "$l1_sum")

  # Have we seen this sum before?
  for i in "${seen[@]}";
  do
    if [[ $i -eq $l1_sum ]];
    then
      been_seen=1
    fi
  done
  if [[ "$been_seen" -eq 0 ]];
  then
    seen+=("$l1_sum")
    echo "Seen: ${seen[@]}"
    total_sum=$((l1_sum + total_sum))
  fi
  been_seen=0

  #********************************************
  # Level 2 (second button):
  #********************************************

  for l2_button in "${tr_bs[@]}"
  do
    l2_sum=$l1_sum
    l2_sum=$(button_arit "$l2_button" "$l2_sum")

    # Have we seen this sum before?
    for i in "${seen[@]}";
    do
      if [[ $i -eq $l2_sum ]];
      then
        been_seen=1
      fi
    done
    if [[ "$been_seen" -eq 0 ]];
    then
      seen+=("$l2_sum")
      echo "Seen: ${seen[@]}"
      total_sum=$((l2_sum + total_sum))
    fi
    been_seen=0

  #********************************************
  # Level 3 (third button):
  #********************************************

    for l3_button in "${tr_bs[@]}"
    do
      l3_sum=$l2_sum
      l3_sum=$(button_arit "$l3_button" "$l3_sum")

      # Have we seen this sum before?
      for i in "${seen[@]}";
      do
        if [[ $i -eq $l3_sum ]];
        then
          been_seen=1
        fi
      done
      if [[ "$been_seen" -eq 0 ]];
      then
        seen+=("$l3_sum")
        echo "Seen: ${seen[@]}"
        total_sum=$((l3_sum + total_sum))
      fi
      been_seen=0
    done
  done
done

# Total_sum:
echo "Total sum: $total_sum"
seen_sum=0
for i in "${seen[@]}";
do
  seen_sum=$((seen_sum + i))
done
echo "Seen sum :$seen_sum"
