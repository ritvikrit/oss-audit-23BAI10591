#!/bin/bash
# Script 2: FOSS Package Inspector [cite: 125]
# Author: [Ritvik Marwah]

PACKAGE="python3" # Your chosen software [cite: 133]

# Check if package is installed using dpkg (Debian/Ubuntu) [cite: 128, 134]
if dpkg -l $PACKAGE &>/dev/null; then [cite: 135]
    echo "$PACKAGE is installed." [cite: 138]
    # Use pipe and grep to find version/summary [cite: 128, 139]
    dpkg -s $PACKAGE | grep -E 'Version|License|Description' [cite: 139]
else
    echo "$PACKAGE is NOT installed." [cite: 140]
fi

# Case statement for philosophy notes [cite: 128, 141]
case $PACKAGE in [cite: 141]
    python3) echo "Philosophy: A language shaped entirely by community."[cite: 24, 144];;
    httpd) echo "Apache: the web server that built the open internet"[cite: 143];;
    mysql) echo "MySQL: open source at the heart of millions of apps"[cite: 144];;
    *) echo "FOSS: Software that respects your freedom." ;;
esac
