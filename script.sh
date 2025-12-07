#!/bin/bash

if [ $# -ne 1 ]; then
  echo "Usage: $0 TARGET_DIR"
  exit 1
fi

target="$1"

if [ ! -d "$target" ]; then
  echo "Error: '$target' is not a directory"
  exit 1
fi

for item in "$target"/*; do
  if [ ! -e "$item" ]; then
    break
  fi

  name=$(basename "$item")

  if [ -d "$item" ]; then
    echo "Directory '$name' found"
  elif [ -f "$item" ]; then
    newdir="$target/${name}_dir"
    mkdir -p "$newdir"
    mv "$item" "$newdir/"
    echo "File '$name' has been moved to '${name}_dir'"
  fi
done

