#!/usr/bin/env bash
# Example job: environment report. Writes a file into ./outputs/.
set -euo pipefail
echo "hello from GitHub Actions"
uname -a
nproc
free -h
df -h . | tail -1
mkdir -p outputs
{
  echo "cpus: $(nproc)"
  echo "mem: $(free -m | awk '/^Mem:/{print $2" MB"}')"
  echo "date: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
} > outputs/env.txt
cat outputs/env.txt
