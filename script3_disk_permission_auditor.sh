#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Shrasti Singh
# Course: Open Source Software
# Description: Loops through key Linux system directories and reports
#              their permissions, owner, group, and disk usage.
#              Also checks Git's specific config directory.

# -----------------------------------------------
# ARRAY — list of important system directories to audit
# -----------------------------------------------
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "=============================================="
echo "       Directory & Permission Audit Report"
echo "=============================================="
echo ""

# -----------------------------------------------
# FOR LOOP — iterate through each directory in the list
# -----------------------------------------------
for DIR in "${DIRS[@]}"; do

    # Check if the directory actually exists before inspecting it
    if [ -d "$DIR" ]; then

        # Extract permissions, owner, and group using ls and awk
        # ls -ld gives long listing of the directory itself (not contents)
        # awk pulls fields: $1=permissions, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')

        # Get disk usage with du; 2>/dev/null suppresses permission errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        echo "  Directory : $DIR"
        echo "  Size      : $SIZE"
        echo "  Perms     : $PERMS"
        echo "  Owner     : $OWNER  |  Group: $GROUP"
        echo "  ----------------------------------------------"

    else
        # Directory does not exist on this system
        echo "  [SKIP] $DIR — does not exist on this system"
        echo "  ----------------------------------------------"
    fi

done

echo ""
echo "=============================================="
echo "  Git Configuration Directory Check"
echo "=============================================="
echo ""

# -----------------------------------------------
# GIT-SPECIFIC CHECK — inspect directories Git uses on this system
# These are the locations where Git stores its config and data
# -----------------------------------------------

# Array of Git-related paths to check
GIT_PATHS=(
    "/usr/bin/git"              # Git binary location
    "/etc/gitconfig"            # System-wide Git config
    "$HOME/.gitconfig"          # User-level Git config
    "$HOME/.git"                # Would exist if home dir is a repo
)

for GPATH in "${GIT_PATHS[@]}"; do

    if [ -e "$GPATH" ]; then
        # -e checks if path exists (file or directory)
        GPERMS=$(ls -ld "$GPATH" | awk '{print $1}')
        GOWNER=$(ls -ld "$GPATH" | awk '{print $3}')
        echo "  [FOUND]   $GPATH"
        echo "  Perms: $GPERMS  |  Owner: $GOWNER"
    else
        echo "  [NOT FOUND] $GPATH"
    fi
    echo "  ----------------------------------------------"

done

echo ""
echo "  Why permissions matter for Git:"
echo "  ~/.gitconfig should be readable only by your user."
echo "  /etc/gitconfig is system-wide and owned by root."
echo "  Misconfigured permissions can expose credentials."
echo "=============================================="
