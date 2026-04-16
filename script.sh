#!/bin/bash

LOG_FILE=$1
KEYWORD=${2:-error}

if [ ! -f "$LOG_FILE" ];
then
	echo "ERROR: FILE NOT FOUND!"
	exit 1
fi

echo "===== LOG ANALYSIS REPORT ====="
echo ""

LINE_COUNT=$(wc -l < "$LOG_FILE")
MATCH_COUNT=$(grep -ir "$KEYWORD" "$LOG_FILE" | wc -l)

LAST_MATCH=$(grep -i "$KEYWORD" "$LOG_FILE" | tail -1)

echo "FILE: $LOG_FILE"
echo "KEYWORD: $KEYWORD"
echo "TOTAL LINES: $LINE_COUNT"
echo "MATCHES FOUND: $MATCH_COUNT"
echo ""

echo "LAST MATCH"
echo "$LAST_MATCH"

echo "================================"


