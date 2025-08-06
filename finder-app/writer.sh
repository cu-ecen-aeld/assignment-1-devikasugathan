#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Error: Missing parameters."
  echo "Usage: $0 <file-path> <string-to-write>"
  exit 1
fi

writefile="$1"
writestr="$2"

mkdir -p "$(dirname "$writefile")"
echo "$writestr" > "$writefile"

if [ $? -ne 0 ]; then
  echo "Error: Could not write to file '$writefile'."
  exit 1
fi
