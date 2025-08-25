#!/usr/bin/env bash

shopt -s globstar nullglob
#################################
### ALTER TO CUSTOMIZE SCRIPT ###
EXPRESSION=$1
PROGRESS_CHAR='-'
EMPTY_CHAR=' '
MAX_N_FILES=100
#################################
delete_file() {
  local file=$1
  local size=$2
  local index=$3
  local bar_size=50
  local perc_done=$(($index * 100 / $size))
  local progress_bar=$(($perc_done * $bar_size / 100))

  # This will give time to generate the progress bar
  # sleep 0.01
  # Add in the line below the command to be executed
  rm -rf $file

  local string='['
  local i
  for ((i = 0; i < $progress_bar; i++)); do
    string+=$PROGRESS_CHAR
  done
  # Enable this to a pointer to the end of bar
  string+='>'
  for ((i = $progress_bar; i < $bar_size; i++)); do
    string+=$EMPTY_CHAR
  done
  string+=']'
  echo -ne "$string $perc_done% \r"
}

echo "Looking for files ..."
files=($(find ~ -wholename "${EXPRESSION}" -print))
clear
len=${#files[@]}
echo "Found $len files"
if [[ $len > $MAX_N_FILES ]]; then
  echo "To many files, refine query or edit MAX_N_FILES variable (!WARNING may corrupt files)"
fi
i=1
for file in "${files[@]}"; do
  delete_file "$file" "$len" "$i"
  ((i++))
done
echo
