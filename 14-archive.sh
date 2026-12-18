#!/bin/bash

source_dir="$1"
dest_dir="$2"
days="${3:-14}"

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

usage(){
	echo -e "${R} USAGE:: $0 [SOURCE_DIR] [DESTINATION_DIR] [days(optional, default is for 14 days)]${N}"
	exit 1
}

if [ -z "$source_dir" ] || [ -z "$dest_dir" ]; then
    echo "Either Source or destination directory is missing"
	usage
fi

if [ ! -d "$source_dir" ]; then
    echo "Source directory $source_dir does not exists"
	exit 1
fi

if [ ! -d "$dest_dir" ]; then 
    echo "Destination Directory $dest_dir does not exists"
	exit 1
fi

echo "Scanning files older than $days in $source_dir"
files_to_archive=$(find $source_dir -name "*.log" -type f -mtime +$days)

if [ -z "$files_to_archive" ]; then
    echo "Log files are  not found"
	exit 0
fi

timestamp=$(date +%Y-%m-%d-%H-%M-%S)
file_name="$dest_dir/log.$timestamp.tar.gz"

tar -czf "$file_name" "$files_to_archive" 

if [ $? -ne 0 ]; then
    echo "Log archival is failed"
	exit 1
else
    echo "Files are archived: $files_to_archive"
	while IFS= read -r line
	do
	    echo "Files to be deleted: $line"
	    rm -f $line
	done <<< "$files_to_archive"
fi
