#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Shrasti Singh
# Course: Open Source Software
# Description: Interactively asks the user three questions and generates
#              a personalised open source philosophy statement saved to a file.
# Concepts: read (user input), string concatenation, writing to file with >>,
#           date command, aliases demonstrated via comments.

# -----------------------------------------------
# ALIAS CONCEPT (demonstrated via comment)
# In an interactive shell you could define:
#   alias today='date +%d-%B-%Y'
# Aliases are shortcuts for commands — a small example of
# the open-source philosophy: reuse and share what works.
# In scripts, aliases are not active by default, so we use
# the full command below instead.
# -----------------------------------------------

echo "=============================================="
echo "     Open Source Manifesto Generator"
echo "     Chosen Software: Git (GPL v2)"
echo "=============================================="
echo ""
echo "  Answer three questions to generate your"
echo "  personal open source philosophy statement."
echo ""

# -----------------------------------------------
# READ — get interactive input from the user
# -p flag shows a prompt string before waiting for input
# -----------------------------------------------
read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
echo ""
read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""

# -----------------------------------------------
# DATE — get today's date for the manifesto timestamp
# -----------------------------------------------
DATE=$(date '+%d %B %Y')

# -----------------------------------------------
# OUTPUT FILE — named after the current user for personalisation
# -----------------------------------------------
OUTPUT="manifesto_$(whoami).txt"

# -----------------------------------------------
# STRING CONCATENATION + WRITE TO FILE
# Using >> appends each echo line to the output file
# Using >  on the first line creates/overwrites the file fresh
# -----------------------------------------------

# Create (or overwrite) the file with the header
echo "==============================================" > "$OUTPUT"
echo "       MY OPEN SOURCE MANIFESTO"              >> "$OUTPUT"
echo "       Generated on: $DATE"                   >> "$OUTPUT"
echo "       Author: $(whoami)"                     >> "$OUTPUT"
echo "==============================================" >> "$OUTPUT"
echo ""                                             >> "$OUTPUT"

# Compose the personalised philosophy paragraph using the user's answers
echo "  Every day, I rely on $TOOL — a tool that exists"         >> "$OUTPUT"
echo "  because someone chose to build it in the open and"       >> "$OUTPUT"
echo "  share it freely with the world."                         >> "$OUTPUT"
echo ""                                                          >> "$OUTPUT"
echo "  To me, freedom in software means $FREEDOM."             >> "$OUTPUT"
echo "  Just as Git was born from the belief that developers"    >> "$OUTPUT"
echo "  should control their own tools, I believe that"         >> "$OUTPUT"
echo "  knowledge and code belong to everyone."                  >> "$OUTPUT"
echo ""                                                          >> "$OUTPUT"
echo "  One day, I will build $BUILD and release it freely —"   >> "$OUTPUT"
echo "  because the open-source movement taught me that the"     >> "$OUTPUT"
echo "  best software is built together, not in isolation."      >> "$OUTPUT"
echo ""                                                          >> "$OUTPUT"
echo "  I stand on the shoulders of giants:"                    >> "$OUTPUT"
echo "  Linus Torvalds (Linux, Git), Richard Stallman (GNU),"   >> "$OUTPUT"
echo "  and every contributor who chose sharing over secrecy."  >> "$OUTPUT"
echo ""                                                          >> "$OUTPUT"
echo "==============================================" >> "$OUTPUT"
echo "  Signed: $(whoami) | Date: $DATE"            >> "$OUTPUT"
echo "==============================================" >> "$OUTPUT"

# -----------------------------------------------
# DISPLAY — show the saved file path and print its contents
# -----------------------------------------------
echo "  [SAVED] Manifesto written to: $OUTPUT"
echo ""
echo "=============================================="
echo "  Here is your manifesto:"
echo "=============================================="
echo ""

# cat prints the contents of the file to the terminal
cat "$OUTPUT"
