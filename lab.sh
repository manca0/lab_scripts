#!/bin/bash
#



check_disk_usage() {
	local dir="$1"
	local threshold="$2"

	if [ ! -d "$dir" ]; then
		echo  "Error: directory "$dir" not exist!"
		return 1
	fi

	local usage=$(df "$dir" | awk 'NR==2 {gsub("%", "", $5); print $5}')
	
	echo "Directory: $dir"
	echo "Current usage: $usage%"
	echo "Threshold: $threshold%"

	if [ "$usage" -ge "$threshold" ]; then
		echo "WARNING: usage of disk is greater $threshold%!"
	        return 1
        else
		echo "Usage of disk is normal"
		return 0
	fi
}


if [ $# -ne 2 ]; then 
	echo "Usage: $0 <directory> <threshold_percent>"
	echo "Example: $0 / 80"
	exit 1
fi

check_disk_usage "$1" "$2"











