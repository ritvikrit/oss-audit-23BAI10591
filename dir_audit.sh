#!/bin/bash
# Script 3: Disk and Permission Auditor [cite: 145]
# Author: Ritvik Marwah

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp") [cite: 152]

echo "Directory Audit Report" [cite: 153]
echo "----------------------"

for DIR in "${DIRS[@]}"; do [cite: 154]
    if [ -d "$DIR" ]; then [cite: 155]
        # Extract permissions and size using awk and cut [cite: 148, 157]
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}') [cite: 157]
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1) [cite: 157]
        echo "$DIR => Permissions: $PERMS | Size: $SIZE" [cite: 157]
    else
        echo "$DIR does not exist on this system" [cite: 161]
    fi
done
