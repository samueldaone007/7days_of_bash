#!/bin/bash

echo "Start Backup"

folder=${1:-}

if [[ -z $folder ]]; then
	echo "No input run again"
	exit 1
fi

folder_bak="${folder%/}.backup.$(date +%Y%m%d-%H%M%S)"
cp -a -- "$folder" "$folder_bak"
echo "$folder_bak"

# rotation: keep the 3 newest
mapfile -t old < <(ls -1dt -- "${folder%/}".backup.* | tail -n +4)
for d in "${old[@]}"; do
	rm -rf -- "$d"
	echo "removed $d"
done
