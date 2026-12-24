#!/usr/bin/env bash
set -u
[[ "$(uname -s)" == Linux ]] || { echo 'Run on the Linux VM.' >&2; exit 1; }
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
out="$repo/evidence";mkdir -p "$out"
{ date -u; whoami; hostname; pwd; id; } > "$out/identity.txt"
if [[ -d "$repo/linux_lab" ]]; then
  if command -v tree >/dev/null 2>&1; then tree "$repo/linux_lab" > "$out/lab-tree.txt"; else ls -R "$repo/linux_lab" > "$out/lab-tree.txt"; fi
  [[ -f "$repo/linux_lab/readme.txt" ]] && { head -n 3 "$repo/linux_lab/readme.txt"; tail -n 2 "$repo/linux_lab/readme.txt"; wc -w "$repo/linux_lab/readme.txt"; grep 'Linux' "$repo/linux_lab/readme.txt" || true; } > "$out/readme-checks.txt"
fi
{ df -h; free -h; uptime; who; lscpu; } > "$out/system-monitoring.txt" 2>&1
{ ip a; hostname; ss -tulnp; } > "$out/network-observations.txt" 2>&1
if [[ -r /var/log/syslog ]]; then tail -n 10 /var/log/syslog > "$out/system-log-last10.txt"; elif [[ -r /var/log/messages ]]; then tail -n 10 /var/log/messages > "$out/system-log-last10.txt"; else echo 'System log not readable or absent; inspect VM journal/logs manually.' > "$out/system-log-last10.txt"; fi
echo 'Real read-only evidence captured. Review sensitive details before publication.'
