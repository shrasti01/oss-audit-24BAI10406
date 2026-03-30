#!/bin/bash
# Script 1: System Identity Report
# Author: Shrasti Singh
# Course: Open Source Software
# Description: Displays a welcome screen with Linux system information
#              and identifies the open-source license covering the OS.

# -----------------------------------------------
# VARIABLES — store key info using command substitution
# -----------------------------------------------
STUDENT_NAME="Shrasti Singh"
SOFTWARE_CHOICE="Git"

KERNEL=$(uname -r)                        # Get kernel version
USER_NAME=$(whoami)                       # Get current logged-in user
HOME_DIR=$HOME                            # Get home directory path
UPTIME=$(uptime -p)                       # Human-readable uptime
CURRENT_DATE=$(date '+%d %B %Y')          # Formatted current date
CURRENT_TIME=$(date '+%H:%M:%S')          # Current time

# Get Linux distro name from /etc/os-release file
DISTRO=$(grep ^PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')

# -----------------------------------------------
# DISPLAY — print formatted system information
# -----------------------------------------------
echo "=============================================="
echo "      Open Source Audit — $STUDENT_NAME       "
echo "      Chosen Software   : $SOFTWARE_CHOICE    "
echo "=============================================="
echo ""
echo "  Linux Distribution : $DISTRO"
echo "  Kernel Version     : $KERNEL"
echo "  Logged-in User     : $USER_NAME"
echo "  Home Directory     : $HOME_DIR"
echo "  System Uptime      : $UPTIME"
echo "  Current Date       : $CURRENT_DATE"
echo "  Current Time       : $CURRENT_TIME"
echo ""
echo "=============================================="
echo "  LICENSE INFORMATION"
echo "=============================================="
echo ""
# The Linux kernel (and the OS environment here) is licensed under GPL v2.
# GPL v2 = GNU General Public License version 2
# It guarantees: freedom to run, study, share, and modify the software.
echo "  This Linux system runs on the Linux Kernel."
echo "  The Linux Kernel is licensed under:"
echo "  GNU General Public License version 2 (GPL v2)"
echo ""
echo "  GPL v2 guarantees four freedoms:"
echo "    1. Freedom to RUN the program for any purpose"
echo "    2. Freedom to STUDY and modify the source code"
echo "    3. Freedom to REDISTRIBUTE copies"
echo "    4. Freedom to DISTRIBUTE modified versions"
echo ""
echo "  Git (your chosen software) is also GPL v2 licensed."
echo "============================================================="
