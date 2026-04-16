#!/bin/bash

# check if file is provided

if [ $# -eq 0 ]; then
	    echo "Usage: $0 <filename>"
	        exit 1
fi

file=$1

# Check if file exists

if [ ! -f "$file" ]; then
	    echo "File not found!"
	        exit 1
fi

echo "===== TEXT FORMAT ANALYZER ====="
echo "Analyzing file: $file"
echo

# Line count

lines=$(wc -l < "$file")
echo "Total Lines: $lines"

# Word count

words=$(wc -w < "$file")
echo "Total Words: $words"

# Character count

chars=$(wc -m < "$file")
echo "Total Characters: $chars"

# Sentence count (based on ., !, ?)

sentences=$(grep -o '[.!?]' "$file" | wc -l)
echo "Total Sentences: $sentences"

# Uppercase letters

uppercase=$(grep -o '[A-Z]' "$file" | wc -l)
echo "Uppercase Letters: $uppercase"

# Lowercase letters

lowercase=$(grep -o '[a-z]' "$file" | wc -l)
echo "Lowercase Letters: $lowercase"

# Digits

digits=$(grep -o '[0-9]' "$file" | wc -l)
echo "Digits: $digits"

# Special characters

special=$(grep -o '[^a-zA-Z0-9[:space:]]' "$file" | wc -l)
echo "Special Characters: $special"

# Most frequent word

echo
echo "Most Frequent Word:"
tr '[:upper:]' '[:lower:]' < "$file" | \
	tr -c 'a-z' '\n' | \
	sort | uniq -c | sort -nr | head -1

echo
echo "===== ANALYSIS COMPLETE ====="
