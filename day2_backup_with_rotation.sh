#!/bin/bash

echo "Start Backup"

folder=$1

if [[ $folder == "" ]]; then
	echo "No input run again"
else
	folder_bak=$folder.backup
	mkdir $folder_bak
	cp "$folder" "$folder_bak"
	timestamp=$(stat -c '%w' $folder_bak)
	echo  $timestamp $folder_bak
fi
