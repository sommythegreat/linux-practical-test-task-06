#!/usr/bin/env bash
set -euo pipefail
[[ "$(uname -s)" == Linux && "$(id -u)" -ne 0 ]] || { echo 'Run as a regular Linux VM user.' >&2; exit 1; }
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
base="$repo/linux_lab"
[[ ! -e "$base" ]] || { echo 'linux_lab already exists; refusing to overwrite.' >&2; exit 1; }
mkdir -p "$base/docs" "$base/scripts"
printf 'Welcome to Linux Practice
' > "$base/readme.txt"
touch "$base/notes.txt" "$base/script.sh"
cp "$base/readme.txt" "$base/docs/readme.txt"
mv "$base/notes.txt" "$base/docs/notes.txt"
rm "$base/script.sh"
ls -R "$base"
echo 'Activity 1 starter complete. Use Nano to add your name and kernel/FHS/shell notes to linux_lab/readme.txt.'
