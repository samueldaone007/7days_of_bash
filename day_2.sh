#!/bin/bash

echo "Welcome to the Interactive File and Directory Explorer!"

while true; do
    echo "Files and Directories in the Current Path:"
    ls -lh

    read -p "Enter a line of text (Press Enter without text to exit): " input

    if [[ -z "$input" ]]; then
	    echo "Exiting explorer bye"
	    break
	fi
    echo "Your letter count is ${#input}"
done
