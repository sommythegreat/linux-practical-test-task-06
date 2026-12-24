#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in README.md .github/workflows/validate.yml docs/ACTIVITY-GUIDE.md docs/ANSWERS.md docs/COMMANDS-USED.md docs/CHECKLIST.md evidence/README.md screenshots/README.md reference/'Linux Task 06.pdf' scripts/setup-lab.sh scripts/capture-evidence.sh; do
 [[ -f "$root/$f" ]] || { echo "Missing: $f" >&2; exit 1; }
done
for n in $(seq -w 1 10); do [[ -f "$root/screenshots/$n-$(case "$n" in 01) echo navigation;; 02) echo editing;; 03) echo permissions;; 04) echo archiving;; 05) echo processes;; 06) echo networking;; 07) echo searching;; 08) echo packages;; 09) echo scripting;; 10) echo monitoring;; esac)/.gitkeep" ]] || { echo "Missing screenshot folder $n" >&2; exit 1; }; done
bash -n "$root/scripts/setup-lab.sh" "$root/scripts/capture-evidence.sh"
echo 'Structure and Bash syntax valid.'
