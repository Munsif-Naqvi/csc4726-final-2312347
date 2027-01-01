#!/bin/bash

if [ "$#" -eq 0 ]; then

	echo "Usage: sudo ./backup.sh team"
	exit 1
fi

team="$1"
folder="/srv/$team"
file="/srv/backups/${team}_$(date +%F).tar.gz"

if [ -d "$folder" ]; then
	tar czf "$file" "$folder"
	echo "Saved Backup to $file"
else

	echo "$folder does not exist"
	exit 1
fi
