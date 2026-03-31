#!/bin/bash
# Script 4: Log File Analyzer [cite: 163]
# Usage: ./log_analyzer.sh /var/log/syslog [cite: 169]

LOGFILE=$1 [cite: 170]
KEYWORD=${2:-"error"} # Default keyword is 'error' [cite: 171, 173]
COUNT=0 [cite: 172]

if [ ! -f "$LOGFILE" ]; then [cite: 174]
    echo "Error: File $LOGFILE not found." [cite: 176]
    exit 1 [cite: 176]
fi

# While-read loop to process file line by line [cite: 165, 177]
while IFS= read -r LINE; do [cite: 178]
    if echo "$LINE" | grep -iq "$KEYWORD"; then [cite: 179]
        COUNT=$((COUNT + 1)) [cite: 181]
    fi
done < "$LOGFILE" [cite: 182]

echo "Keyword '$KEYWORD' found $COUNT times in $LOGFILE" [cite: 183]
echo "Last 5 matches:"
grep -i "$KEYWORD" "$LOGFILE" | tail -n 5 [cite: 184]
