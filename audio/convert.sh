#!/bin/bash

# Check if a directory was provided as an argument
if [ -z "$1" ]; then
    echo "Usage: $0 <directory>"
    echo "Example: $0 /path/to/your/mp3s"
    exit 1
fi

# Check if the directory exists
if [ ! -d "$1" ]; then
    echo "Directory not found: $1"
    exit 1
fi

# Change to the specified directory
cd "$1" || exit 1

# Loop through all .mp3 files in the directory
for file in *.mp3; do
    echo "Converting: $file"
    ffmpeg -hide_banner -loglevel panic -hwaccel auto -i "$file" -threads 1 -acodec pcm_s16le -ac 1 -ar 16000 "${file%.mp3}.wav" -y
done

echo "Conversion complete."