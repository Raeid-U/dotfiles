#!/usr/bin/env bash

# Usage:
#   ./time-report.sh              # runs: tty-clock -s -c -t -S
#   ./time-report.sh <cmd> [args] # runs your command instead

set -u

# Pick command to run
if (( $# == 0 )); then
  command -v tty-clock >/dev/null 2>&1 || {
    echo "Error: tty-clock not found in PATH" >&2
    exit 127
  }
  cmd=(tty-clock -s -c -t -S)
else
  cmd=("$@")
fi

start_epoch=$(date +%s)
start_str=$(date +"%Y/%m/%d %H:%M:%S %Z")

cleanup() {
  local exit_code=$?
  trap - EXIT INT TERM

  local end_epoch end_str diff days hours mins secs
  end_epoch=$(date +%s)
  end_str=$(date +"%Y/%m/%d %H:%M:%S %Z")

  diff=$(( end_epoch - start_epoch ))
  (( diff < 0 )) && diff=0

  days=$(( diff / 86400 ))
  hours=$(( (diff % 86400) / 3600 ))
  mins=$(( (diff % 3600) / 60 ))
  secs=$(( diff % 60 ))

  printf '\n\033[7m Time Report \033[0m\n\n'
  printf '    Started at : %s\n' "$start_str"
  printf '    Ended at   : %s\n\n' "$end_str"
  printf '    Total time : %02d:%02d:%02d:%02d\n\n' "$days" "$hours" "$mins" "$secs"

  exit "$exit_code"
}

trap cleanup EXIT INT TERM

"${cmd[@]}"

