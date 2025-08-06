#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Error: Missing parameters."
  echo "Usage: $0 <directory> <search-string>"
  exit 1
fi

filesdir="$1"
searchstr="$2"

if [ ! -d "$filesdir" ]; then
  echo "Error: '$filesdir' is not a directory."
  exit 1
fi


num_files=$(find "$filesdir" -type f | wc -l)
num_matching_lines=$(grep -r --include="*" -F "$searchstr" "$filesdir" 2>/dev/null | wc -l)

echo "The number of files are $num_files and the number of matching lines are $num_matching_lines"
