#!/usr/bin/env  bash

# Adventure of code 2026
# Day 5, puzzle 2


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

# Control array:
check_seen+=("0")

# Initial sum=0

# Variable for the total sum (the answer): 
total_sum=0

# Have we ssen the sum before?
been_seen=0

new+=("0")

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
# Main loop:
#***********************************

while [ 1 ];
do

seen_len="${#seen[@]}"
check_seen_len="${#check_seen[@]}"

  if [[ $seen_len -gt 1 && $seen_len -eq $check_seen_len ]];
 
 then
    break
  else
    check_seen=("${seen[@]}")
  fi
  loop_seen=("${new[@]}")
  new=()

  #********************************************
  # Loop going through the recently seen array:
  #********************************************
  for elem in "${loop_seen[@]}";
  do

    #***********************************
    # Loop for going through buttons:
    #***********************************
    
    # Loop for button actions:
    for l_button in "${tr_bs[@]}";
    do

      # Dont bother:
      # Hardcoded numbers here:
      if [[ "$l_button" == "*7" && $item -gt 1429 ]];
      then
        continue
      elif [[ "$l_button" == "*8" && $item -gt 1250 ]];
      then
        continue
      elif [[ "$l_button" == "9" && $item -gt 999 ]];
      then
        continue
      elif [[ "$l_button" == "8" && $item -gt 999 ]];
      then
        continue
      elif [[ "$l_button" == "oct" && $item -gt 4120 ]];
      then
        continue
      fi

      l_sum=$(button_arit "$l_button" "$elem")

      if [[ $l_sum -gt 9999 ]];
      then
        continue
      fi
    
      # Have we seen this sum before?
      for i in "${seen[@]}";
      do
        if [[ $i -eq $l_sum ]];
        then
          been_seen=1
        fi
      done
      if [[ "$been_seen" -eq 0 && $l_sum -lt 10000 ]];
      then
        seen+=("$l_sum")
        new+=("$l_sum")
        echo "Seen: ${new[@]}"
        total_sum=$((l_sum + total_sum))
      fi
      been_seen=0
    
    done
  done
# End Main loop
done

# Total_sum:
echo "Total sum: $total_sum"
seen_sum=0
for i in "${seen[@]}";
do
  seen_sum=$((seen_sum + i))
done
echo "Seen sum: $seen_sum"
