#!/usr/bin/env sh

usage() {
  printf "usage: $0 <DEB_FILE> <OUTPUT_DIR>\n"
}

if [[ "$1" == "-h" ]]; then
  usage
  exit 0
fi

DEB_FILE="$1"
OUTPUT_DIR="$2"

if [[ -z $DEB_FILE || -z $OUTPUT_DIR ]]; then
  usage
  exit 1
fi

mkdir -p $OUTPUT_DIR

# echo "bsdtar -O -xf \"$DEB_FILE\" data.tar.zst | \
#   bsdtar -C \"$OUTPUT_DIR\" -xJf -"

bsdtar -O -xf "$DEB_FILE" data.tar.zst | \
  bsdtar -C "$OUTPUT_DIR" -xJf -
