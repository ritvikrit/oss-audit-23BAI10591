#!/bin/bash
# Script 5: Open Source Manifesto Generator [cite: 185]
# Author: [Ritvik Marwah]

echo "Answer three questions to generate your manifesto." [cite: 192]

# Interactive input [cite: 188, 193]
read -p "1. Name one open-source tool you use every day: " TOOL [cite: 196]
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM [cite: 196]
read -p "3. Name one thing you would build and share freely: " BUILD [cite: 196]

DATE_STR=$(date +'%d %B %Y') [cite: 197]
OUTPUT="manifesto_$(whoami).txt" [cite: 198]

# Compose and write to file [cite: 199, 200]
echo "Open Source Manifesto - Generated on $DATE_STR" > "$OUTPUT"
echo "------------------------------------------------" >> "$OUTPUT"
echo "In the world of technology, I rely on $TOOL to build the future." >> "$OUTPUT"
echo "To me, Open Source is the ultimate $FREEDOM of knowledge." >> "$OUTPUT"
echo "I pledge to build $BUILD and share it with the world freely." >> "$OUTPUT"

echo "Manifesto saved to $OUTPUT" [cite: 201]
cat "$OUTPUT" [cite: 202]
