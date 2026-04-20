#!/bin/bash
# Log Archive Tool
# roadmap.sh DevOps Projects - Project #2

# --- Validation ---

# Check: argument provided?
if [ -z "$1" ]; then
    echo "Usage: $0 <log-directory>"
    exit 1
fi

# Check: argument is a directory?
if [ ! -d "$1" ]; then
    echo "Error: '$1' is not a directory or does not exist."
    exit 1
fi

# Check: argument is readable?
if [ ! -r "$1" ]; then
    echo "Error: '$1' is not readable (permission denied)."
    exit 1
fi

# --- Setup ---

LOG_DIR="$1"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"
ARCHIVE_DIR="$HOME/log-archives"
LOG_FILE="$ARCHIVE_DIR/archive.log"

mkdir -p "$ARCHIVE_DIR"

# --- Operation ---

tar -czf "$ARCHIVE_DIR/$ARCHIVE_NAME" "$LOG_DIR" 2>/dev/null

# --- Log ---

echo "$(date '+%Y-%m-%d %H:%M:%S') - Created archive: $ARCHIVE_NAME" >> "$LOG_FILE"

# --- Summary ---

echo "Archive created: $ARCHIVE_DIR/$ARCHIVE_NAME"

exit 0
