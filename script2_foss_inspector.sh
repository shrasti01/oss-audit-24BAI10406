#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Shrasti Singh
# Course: Open Source Software
# Description: Checks if Git (chosen software) is installed, displays its
#              version and details, and uses a case statement to print
#              philosophy notes about key open-source packages.

# -----------------------------------------------
# VARIABLE — set the package name to inspect
# -----------------------------------------------
PACKAGE="git"

echo "=============================================="
echo "       FOSS Package Inspector"
echo "=============================================="
echo ""

# -----------------------------------------------
# IF-THEN-ELSE — check whether the package is installed
# dpkg -l lists installed packages; grep filters for exact match
# -----------------------------------------------
if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
    echo "  [OK] '$PACKAGE' is INSTALLED on this system."
    echo ""

    # Display version and license info using dpkg
    echo "  --- Package Details ---"
    dpkg -l "$PACKAGE" | grep "^ii" | awk '{print "  Package : "$2"\n  Version : "$3"\n  Arch    : "$4}'
    echo ""

    # Show the installed binary location
    echo "  Binary Location : $(which git)"

    # Show the git version string directly
    echo "  Git Version     : $(git --version)"

else
    # Package is not installed — inform user and suggest install command
    echo "  [NOT FOUND] '$PACKAGE' is NOT installed on this system."
    echo "  To install it, run: sudo apt install git"
    exit 1
fi

echo ""
echo "=============================================="
echo "  Open Source Philosophy Notes"
echo "=============================================="
echo ""

# -----------------------------------------------
# CASE STATEMENT — print a philosophy note based on the package name
# This demonstrates how different FOSS tools represent different values
# -----------------------------------------------
case $PACKAGE in
    git)
        echo "  Git: Built by Linus Torvalds in 2005 when proprietary"
        echo "  version control (BitKeeper) was taken away from the"
        echo "  Linux community. Git is the purest example of open"
        echo "  source solving a real problem — it is now used by"
        echo "  virtually every developer on the planet."
        ;;
    apache2 | httpd)
        echo "  Apache: The web server that built the open internet."
        echo "  Powers ~30% of all websites globally under Apache 2.0."
        ;;
    mysql | mariadb)
        echo "  MySQL/MariaDB: Open source at the heart of millions"
        echo "  of apps. MariaDB was forked from MySQL to preserve"
        echo "  community freedom after Oracle acquired MySQL."
        ;;
    firefox)
        echo "  Firefox: A nonprofit browser fighting for an open web."
        echo "  Created by Mozilla after Netscape's source was released."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris who just wanted to"
        echo "  stream video over their university network. Now the"
        echo "  world's most popular media player — free and open."
        ;;
    python3 | python)
        echo "  Python: A language shaped entirely by community."
        echo "  Guided by the Python Software Foundation (PSF)."
        ;;
    *)
        # Default case if no matching package is found in the list
        echo "  $PACKAGE: An open-source tool that represents the"
        echo "  freedom to use, study, modify, and share software."
        ;;
esac

echo ""
echo "=============================================="
