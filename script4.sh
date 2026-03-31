#!/bin/bash

file_path="$1"
search_term="${2:-error}"
match_count=0

if [ -z "$file_path" ]
then
    echo "Usage: $0 <log_file> [keyword]"
    exit 1
fi

if [ ! -f "$file_path" ]
then
    echo "Error: File not found -> $file_path"
    exit 1
fi

while [ ! -s "$file_path" ]
do
    echo "Waiting for log file to have content..."
    sleep 2
done

echo "Scanning '$file_path' for keyword: '$search_term'"
echo ""

while IFS= read -r line
do
    if [[ "$line" =~ $search_term ]]
    then
        ((match_count++))
    fi
done < "$file_path"

echo ""
echo "Scan complete."
echo "Total matches found: $match_count"

if [ "$match_count" -gt 0 ]
then
    echo ""
    echo "Last 5 matching lines:"
    grep -i "$search_term" "$file_path" | tail -n 5
else
    echo "No matches found."
fi