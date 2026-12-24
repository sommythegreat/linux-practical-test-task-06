# Linux Practical Test | Task 06

A GitHub-ready learning repository for the **10 activities** in `reference/Linux Task 06.pdf`. It documents real Linux practice, commands, screenshots, evidence, and reflection. The repository is a **starter pack**, not a claim that the activities have already been completed.

## Getting started
1. Extract this ZIP into a **Linux lab VM** (Debian/Ubuntu-based recommended for Activity 8). Do not perform privileged operations on a shared or production computer.
2. Open `docs/ACTIVITY-GUIDE.md` and complete activities **1 through 10** in order. Use the command examples as a guide and record what actually happened.
3. From the extracted repository root, run `bash scripts/setup-lab.sh` **once** to create a safe local `linux_lab/` starter structure for Activities 1-2. It refuses to overwrite existing exercise files. Finish the required Nano editing yourself.
4. Run `bash scripts/capture-evidence.sh` from the repository root to save read-only system observations. Capture your own screenshots in `screenshots/01-navigation/` through `screenshots/10-monitoring/`.
5. Complete `docs/ANSWERS.md` and `docs/COMMANDS-USED.md`, review evidence for private information, and commit the results.

## Activity checklist
- [ ] 01 Navigation and file management: `linux_lab`, `docs`, `scripts`, create/copy/move/delete files, `tree` or `ls -R`.
- [ ] 02 File viewing and editing: Nano, name, kernel/FHS/shell functions, `head`, `tail`, `wc`, `grep`.
- [ ] 03 Permissions and ownership: `secure.txt`, `640`, then `777`, optional `student2` and ownership check.
- [ ] 04 Archiving and compression: `backup_test`, tar, gzip, restore and compare.
- [ ] 05 Processes: `sleep 300 &`, `jobs`, `fg`, PID, termination and `top`.
- [ ] 06 Networking: `ip a`, `ping`, `ss`, `hostname`, `/etc/hosts` mapping and verification.
- [ ] 07 Search: `find`, `grep`, recent files, count `.txt` files.
- [ ] 08 Package management: `apt update`, install/verify/remove `tree`, package listing.
- [ ] 09 Bash script: create, execute `hello.sh` with greeting, date and working directory.
- [ ] 10 Monitoring: disk, memory, logs, uptime, users, CPU.

## Repository layout
- `.github/workflows/validate.yml` runs **static** checks on push, pull request or manual trigger.
- `scripts/` includes safe starter setup, read-only evidence capture and validation.
- `linux_lab/` is created by the setup script on your VM; not pre-filled with fake completed work.
- `docs/` has the detailed guide, editable answers, commands record and checklist.
- `evidence/` holds **real command outputs** once captured.
- `screenshots/` contains folders for genuine screenshots from each activity.
- `reference/` contains the supplied assignment PDF.

## Important safeguards
- Activity 3's `chmod 777` is intentionally insecure. Use **only a disposable lab file** and restore restrictive permissions after documenting the exercise.
- Only create `student2` if permitted. Never change ownership of unrelated files.
- Activity 5: kill **only the `sleep` process you started**.
- Activity 6: edit `/etc/hosts` manually and only on your authorised VM. Back it up first; don't blindly append duplicate entries.
- Activity 8: `apt` changes the VM. Perform manually and avoid removing packages needed by other users.
- Logs and process outputs may contain sensitive data; review before pushing to a public repository.

## Upload to GitHub
Create an **empty** repository (no extra README). Open Git Bash or Linux terminal **inside this extracted project directory**, then:

```bash
pwd
ls -la
git init -b main
git add .
git commit -m "Add Linux practical test task 06"
git remote add origin YOUR_GITHUB_REPOSITORY_HTTPS_URL
git push -u origin main
```

Replace the URL with your own repository URL. If the remote already contains commits, clone it and add these files instead.

> **Authenticity:** No screenshots, terminal results, or personal lab observations have been fabricated. GitHub Actions only checks the repository files and scripts, not the completion of the VM exercises.
