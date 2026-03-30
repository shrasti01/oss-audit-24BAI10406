nano README.md
```

**Step 2** — Delete whatever is there and paste this (fill in your details):
```
# OSS Capstone Project — Git Audit

**Student Name:** Shrasti Singh
**Roll Number:** [Your Roll Number]
**Course:** Open Source Software
**Chosen Software:** Git (Licensed under GPL v2)

---

## About This Project

This project is a structured audit of Git — one of the most important
open-source tools ever created. It covers Git's origin story, its
GPL v2 license, its Linux footprint, its FOSS ecosystem, and a
comparison with proprietary alternatives.

---

## Shell Scripts — Description

### Script 1 — System Identity Report
**File:** script1_system_identity.sh
**What it does:** Displays a welcome screen showing the Linux distribution,
kernel version, logged-in user, home directory, system uptime, current
date and time, and the open-source license covering the OS and Git.
**Concepts used:** Variables, command substitution $(), echo, /etc/os-release parsing

### Script 2 — FOSS Package Inspector
**File:** script2_foss_inspector.sh
**What it does:** Checks whether Git is installed on the system using dpkg,
displays its version, binary location, and uses a case statement to print
open-source philosophy notes about Git and other FOSS packages.
**Concepts used:** if-then-else, dpkg -l, grep, pipe, case statement

### Script 3 — Disk and Permission Auditor
**File:** script3_disk_permission_auditor.sh
**What it does:** Loops through key Linux system directories (/etc, /var/log,
/home, /usr/bin, /tmp) and reports their size, permissions, owner and group.
Also checks Git-specific paths like ~/.gitconfig and /usr/bin/git.
**Concepts used:** for loop, arrays, ls -ld, awk, du -sh, if-d check

### Script 4 — Log File Analyzer
**File:** script4_log_analyzer.sh
**What it does:** Reads a log file line by line, counts how many lines
contain a given keyword, shows a summary, and prints the last 5 matching lines.
Includes retry logic if the file is missing or empty.
**Concepts used:** while read loop, if-then, counter variables, $1 $2 arguments, tail, grep

### Script 5 — Open Source Manifesto Generator
**File:** script5_manifesto_generator.sh
**What it does:** Asks the user three interactive questions and generates a
personalised open-source philosophy statement, saved to a .txt file.
**Concepts used:** read, string concatenation, > and >> file writing, date command

---

## How to Run Each Script on Linux

> Make sure you are on a Linux system (Ubuntu recommended).
> All scripts require Bash.

**Step 1 — Clone this repository:**
git clone git@github.com:yourusername/oss-audit-22BCE1234.git
cd oss-audit-22BCE1234

**Step 2 — Give execute permission to all scripts:**
chmod +x *.sh

**Step 3 — Run each script:**

Script 1:   ./script1_system_identity.sh
Script 2:   ./script2_foss_inspector.sh
Script 3:   ./script3_disk_permission_auditor.sh
Script 4:   ./script4_log_analyzer.sh /var/log/dpkg.log git
Script 5:   ./script5_manifesto_generator.sh

---

## Dependencies

- Bash (pre-installed on all Linux systems)
- Git (sudo apt install git)
- dpkg (pre-installed on Ubuntu/Debian systems)
- Standard Linux utilities: awk, grep, du, ls, date, uname

---

## License

This project is submitted as part of the Open Source Software course.
Git, the audited software, is licensed under GNU GPL v2.
