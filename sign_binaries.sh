#!/bin/bash

# Sign all executables in the given directories.
#
# Usage: sign_binaries.sh <identity> <directory>...

set -e -o pipefail

IDENTITY=$1
shift

find "$@" -type f -print0 | while IFS= read -r -d '' file; do
  if [[ $(file -b "$file") == Mach-O* ]]; then
    codesign --force --sign "$IDENTITY" "$file"
    codesign --verify --strict "$file"
  fi
done
