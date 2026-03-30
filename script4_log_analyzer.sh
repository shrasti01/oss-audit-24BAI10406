#!/bin/bash
# Script 4: Log File Analyzer
# Author: Shrasti Singh
# Course: Open Source Software
# Description: Reads a log file line by line, counts occurrences of a
#              keyword, prints a summary, and shows the last 5 matching lines.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/dpkg.log error

# -----------------------------------------------
# ARGUMENTS — accept log file path and optional keyword from command line
# $1 = first argument (log file path)
# $2 = second argument (keyword), default is "error" if not provided
# -----------------------------------------------
LOGFILE=$1
KEYWORD=${2:-"error"}    # Use "error" as default keyword if none given

COUNT=0                  # Counter variable to track keyword matches

echo "=============================================="
echo "         Log File Analyzer"
echo "=============================================="
echo ""

# -----------------------------------------------
# VALIDATION — check if a log file argument was provided
# -----------------------------------------------
if [ -z "$LOGFILE" ]; then
    echo "  [ERROR] No log file specified."
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/dpkg.log git"
    exit 1
fi

# -----------------------------------------------
# DO-WHILE STYLE RETRY — attempt to find a valid, non-empty log file
# If the file is missing or empty, suggest an alternative
# -----------------------------------------------
ATTEMPTS=0
MAX_ATTEMPTS=3

while [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do

    if [ ! -f "$LOGFILE" ]; then
        # File does not exist
        echo "  [ATTEMPT $((ATTEMPTS+1))] File not found: $LOGFILE"
        ATTEMPTS=$((ATTEMPTS + 1))

        # Suggest a fallback log file on the system
        FALLBACK="/var/log/dpkg.log"
        if [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; then
            echo "  Trying fallback: $FALLBACK"
            LOGFILE="$FALLBACK"
        fi

    elif [ ! -s "$LOGFILE" ]; then
        # File exists but is empty
        echo "  [ATTEMPT $((ATTEMPTS+1))] File is empty: $LOGFILE"
        ATTEMPTS=$((ATTEMPTS + 1))

    else
        # File exists and has content — break out of retry loop
        break
    fi

done

# Final check after retry attempts
if [ ! -f "$LOGFILE" ] || [ ! -s "$LOGFILE" ]; then
    echo ""
    echo "  [FAILED] Could not find a valid log file after $MAX_ATTEMPTS attempts."
    exit 1
fi

echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo ""

# -----------------------------------------------
# WHILE READ LOOP — read the log file one line at a time
# IFS= preserves whitespace; -r prevents backslash interpretation
# -----------------------------------------------
while IFS= read -r LINE; do

    # IF-THEN — check if this line contains the keyword (case-insensitive)
    # grep -iq : -i = case insensitive, -q = quiet (no output, just exit code)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))    # Increment match counter
    fi

done < "$LOGFILE"    # Redirect file content into the while loop

# -----------------------------------------------
# SUMMARY — display results of the analysis
# -----------------------------------------------
echo "  --- Analysis Complete ---"
echo ""
echo "  Keyword '$KEYWORD' found $COUNT times in:"
echo "  $LOGFILE"
echo ""

# -----------------------------------------------
# LAST 5 MATCHING LINES — show context using grep and tail
# This helps the user see recent occurrences of the keyword
# -----------------------------------------------
echo "  --- Last 5 Lines Matching '$KEYWORD' ---"
echo ""

MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" 2>/dev/null)

if [ -z "$MATCHES" ]; then
    echo "  No lines matching '$KEYWORD' found in the log."
else
    # tail -5 gets the last 5 matching lines
    echo "$MATCHES" | tail -5 | while IFS= read -r MATCH_LINE; do
        echo "  > $MATCH_LINE"
    done
fi

echo ""
echo "=============================================="
echo "  Git Log File Tip:"
echo "  Git itself logs to: ~/.git/logs/HEAD"
echo "  inside any repository. Try running:"
echo "  $0 ~/.git/logs/HEAD commit"
echo "=============================================="
