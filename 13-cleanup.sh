#!/bin/bash

source_dir="$1"
days=${2:-14}
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

usage(){
	echo -e "${R} USUAGE:: $0 [source_dir] [days,(optional to 14 days)]${N}"
	exit 1
}

#check wheather user has given source directory or not
if [ -z "$source_dir" ]; then 
    echo "Missing Parameters"
	usage
fi

#check wheather source directory exists or not
if [ ! -d "$source_dir" ]; then
    echo "Source directory does not exists"
	exit 1
fi

echo "Scanning files older than $days in $source_dir"
files_to_delete="$(find $source_dir -name "*.log" -type f -mtime +$days)"

if [ -z "$files_to_delete" ]; then
    echo "Log files older than $days are not found"
	exit 0
fi




while IFS= read -r line
do
    echo "Files to be deleted: $line"
	rm -f $line
	echo "Files deleted: $line"
done <<< $files_to_delete

