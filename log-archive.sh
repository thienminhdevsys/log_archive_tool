#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 <log-directory>"
  exit 1
fi

log_dir="$1"

if [ ! -d "$log_dir" ]; then
  echo "Directory does not exist: $log_dir"
  exit 1
fi

archive_dir="./archived_logs"
mkdir -p "$archive_dir"

timestamp=$(date +"%Y%m%d_%H%M%S")
archive_file="logs_archive_${timestamp}.tar.gz"
archive_path="$archive_dir/$archive_file"

tar -czf "$archive_path" -C "$(dirname "$log_dir")" "$(basename "$log_dir")"

log_file="$archive_dir/archive_log.txt"
echo "$(date +"%Y-%m-%d %H:%M:%S") - Archived $log_dir to $archive_path" >> "$log_file"

echo "Archive created: $archive_path"
echo "Log updated: $log_file"
