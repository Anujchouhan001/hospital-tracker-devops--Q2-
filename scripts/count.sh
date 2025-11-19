#!/bin/bash
# Count regular files in home/devops/hospital (recursively) and print the count.
TARGET="home/devops/hospital"

if [ ! -d "$TARGET" ]; then
  echo "Directory $TARGET does not exist."
  exit 1
fi

count=$(find "$TARGET" -type f | wc -l)
echo "Total files under $TARGET: $count"
