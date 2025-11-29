#!/bin/bash

# Usage:./media_sorter.sh -i /path/to/input -o /path/to/output [--sort-pictures]

# Supported extensions
PICTURE_EXTENSIONS="jpg jpeg png gif bmp tiff heic webp"
VIDEO_EXTENSIONS="mp4 mov avi mkv flv wmv m4v webm"

# Default values
SORT_PICTURES=false

# Parse arguments
while [[ "$#" -gt 0 ]]; do
  case $1 in
    -i) INPUT_DIR="$2"; shift;;
    -o) OUTPUT_DIR="$2"; shift;;
    --sort-pictures) SORT_PICTURES=true;;
    *) echo "Unknown parameter passed: $1"; exit 1;;
  esac
  shift
done

# Check required arguments
if [[ -z "$INPUT_DIR" || -z "$OUTPUT_DIR" ]]; then
  echo "Usage: $0 -i <input_folder> -o <output_folder> [--sort-pictures]"
  exit 1
fi

# Ensure required tools are installed
for cmd in rdfind exiftool; do
  if! command -v $cmd &> /dev/null; then
    echo "Error: '$cmd' is not installed. Please install it first."
    exit 1
  fi
done

# Step 1: Remove duplicate files
echo "Removing duplicate files with rdfind..."
rdfind -deleteduplicates true "$INPUT_DIR"

# Step 2: Create output directories
mkdir -p "$OUTPUT_DIR/videos"
[[ "$SORT_PICTURES" == false ]] && mkdir -p "$OUTPUT_DIR/pictures"

# Step 3: Process picture files
echo "Processing pictures..."
for ext in $PICTURE_EXTENSIONS; do
  find "$INPUT_DIR" -type f -iname "*.$ext" | while read -r file; do
    if [[ "$SORT_PICTURES" == true ]]; then
      # Extract date from EXIF metadata or fallback to file modification date
      DATE=$(exiftool -d "%Y/%m/%d" -DateTimeOriginal "$file" 2>/dev/null | awk -F': ' '{print $2}')
      [[ -z "$DATE" ]] && DATE=$(date -r "$file" +"%Y/%m/%d")
      DEST="$OUTPUT_DIR/$DATE"
    else
      DEST="$OUTPUT_DIR/pictures"
    fi
    mkdir -p "$DEST"
    cp "$file" "$DEST/"
  done
done

# Step 4: Process video files
echo "Copying videos..."
for ext in $VIDEO_EXTENSIONS; do
  find "$INPUT_DIR" -type f -iname "*.$ext" -exec cp {} "$OUTPUT_DIR/videos/" \;
done

echo "All done!"
