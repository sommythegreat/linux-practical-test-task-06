# Task 06: step-by-step activity guide

Run commands in your **own Linux VM**, not a Windows Git Bash shell. The PDF in `reference/` is the authoritative task. The examples below are guidance; record the commands you actually execute.

## 01 Navigation and file management
Use `bash scripts/setup-lab.sh` once, or do it manually: `mkdir -p linux_lab/docs linux_lab/scripts`, create `readme.txt`, `notes.txt`, `script.sh` in `linux_lab`, write `Welcome to Linux Practice` into `readme.txt`, copy the readme to `docs/`, move notes into `docs/`, remove `script.sh`, then use `tree linux_lab` or `ls -R linux_lab`. Capture the result.

## 02 File viewing and editing
Use `nano linux_lab/readme.txt` and add **your own name** plus short explanations of Kernel, FHS and Shell. Save in Nano with Ctrl+O, Enter, Ctrl+X. Then run `head -n 3 linux_lab/readme.txt`, `tail -n 2 linux_lab/readme.txt`, `wc -w linux_lab/readme.txt`, and `grep Linux linux_lab/readme.txt`. Capture outputs.

## 03 Permissions and ownership
In the lab directory, `touch secure.txt`, `chmod 640 secure.txt`, `ls -l secure.txt`; then `chmod 777 secure.txt` and `ls -l secure.txt`. **Only on a disposable lab VM and if authorised**, create `student2` if absent, change ownership of this specific test file with `sudo chown student2 secure.txt`, and check `ls -l secure.txt`. For security, restore mode `640` when finished. Document each stage; do not modify unrelated files.

## 04 Archiving and compression
Create `backup_test/` with three text files (for example `file1.txt`, `file2.txt`, `file3.txt`). Run `tar -cf backup.tar backup_test`, `gzip -k backup.tar` (creates `backup.tar.gz` while keeping `.tar`), `mkdir restore_test`, `tar -xzf backup.tar.gz -C restore_test`. Verify `ls -R restore_test` and compare originals and restored files with `diff -r backup_test restore_test/backup_test`.

## 05 Process management
In an **interactive Bash terminal** run `sleep 300 &`, then `jobs`, `fg %1` (use the actual job number), suspend with Ctrl+Z if needed, `bg %1`, inspect the **exact sleep PID** using `jobs -l`, then `kill PID` where PID is only the process you started. Run `ps aux | grep '[s]leep'` and `top` (press `q` to exit). Do not kill unrelated processes.

## 06 Networking basics
Run `ip a`, `ping -c 4 google.com`, `ss -tulnp`, `hostname`. Before changing `/etc/hosts`, back it up in your VM. If authorised, add `127.0.0.1 testsite.local` once, then `ping -c 4 testsite.local`. Record the actual output. Never modify shared systems.

## 07 Searching and finding
Run `find / -name readme.txt 2>/dev/null` (may take time), `grep -n 'Linux' linux_lab/docs/*.txt`, `find "$HOME" -type f -mtime -1` for files modified in the past day, and `find "$HOME" -maxdepth 1 -type f -name '*.txt' | wc -l` for `.txt` files directly in home. If your instructor expects recursive home counts, omit `-maxdepth 1` and explain the difference.

## 08 Package management (Debian/Ubuntu)
Only on your own authorised VM, use `sudo apt update`, `sudo apt install tree`, `tree --version`, `sudo apt remove tree`, and `dpkg -l > packages.txt` from the repo root. These are real package changes, so do them manually and review any dependency removal prompts.

## 09 Scripting basics
Create `hello.sh` in your exercise directory with the following lines:

```bash
#!/usr/bin/env bash
echo 'Hello, Linux World!'
date
pwd
```

Run `chmod +x hello.sh` then `./hello.sh`. Save output in evidence.

## 10 Monitoring and logs
Run `df -h`, `free -h`, `tail -n 10 /var/log/syslog` (or `/var/log/messages` if available), `uptime`, `who`, and `lscpu`. Run `bash scripts/capture-evidence.sh` to save read-only outputs; add screenshots from your own session.
