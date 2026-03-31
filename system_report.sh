#!/bin/bash
# Script 1: System Identity Report [cite: 93]
# Author: [Your Name] [cite: 103]
# Course: Open Source Software [cite: 104]

# --- Variables [cite: 105]
STUDENT_NAME="Ritvik Marwah"
SOFTWARE_CHOICE="Python" # Based on your interest

# System info using command substitution [cite: 99, 109]
KERNEL=$(uname -r) [cite: 110]
USER_NAME=$(whoami) [cite: 110]
UPTIME=$(uptime -p) [cite: 111]
DISTRO=$(grep "PRETTY_NAME" /etc/os-release | cut -d'=' -f2 | tr -d '"')
CURRENT_DATE=$(date)

# --- Display [cite: 113]
echo "=========================================="
echo "      $SOFTWARE_CHOICE Open Source Audit" [cite: 117]
echo "=========================================="
echo "Student: $STUDENT_NAME" [cite: 118]
echo "Kernel : $KERNEL" [cite: 120]
echo "User   : $USER_NAME" [cite: 122]
echo "Home   : $HOME" [cite: 96]
echo "Distro : $DISTRO" [cite: 124]
echo "Uptime : $UPTIME" [cite: 123]
echo "Date   : $CURRENT_DATE" [cite: 124]
echo "------------------------------------------"
echo "License: This system is powered by the GPL and other FOSS licenses." [cite: 98]
