#!/usr/bin/env bash
set -euo pipefail

payload=$(cat)

# Extract fields from agy statusLine JSON payload (session_id mirrors conversation_id)
IFS=$'\t' read -r raw_session cur_in cur_out < <(
  printf '%s' "$payload" | jq -r '[
    (.session_id // "default"),
    (.context_window.total_input_tokens // 0),
    (.context_window.total_output_tokens // 0)
  ] | @tsv' 2>/dev/null || printf 'default\t0\t0\n'
)

[[ "$cur_in" =~ ^[0-9]+$ ]] || cur_in=0
[[ "$cur_out" =~ ^[0-9]+$ ]] || cur_out=0

# Sanitize session_id for safe filename usage
session_id=$(printf '%s' "${raw_session:-default}" | tr -c 'A-Za-z0-9._-' '_')
if [[ -z "$session_id" ]]; then
  session_id="default"
fi

state_dir="${HOME}/.grwna-agents/artifacts/agy-tokens"
mkdir -p "$state_dir"
state_file="${state_dir}/${session_id}.state"

if [[ -f "$state_file" ]]; then
  read -r last_in last_out acc_in acc_out < "$state_file"
else
  last_in=0 last_out=0 acc_in=0 acc_out=0
fi

# Accumulate positive deltas; if current < last (compaction reset), add current directly
if (( cur_in >= last_in )); then
  acc_in=$(( acc_in + (cur_in - last_in) ))
else
  acc_in=$(( acc_in + cur_in ))
fi

if (( cur_out >= last_out )); then
  acc_out=$(( acc_out + (cur_out - last_out) ))
else
  acc_out=$(( acc_out + cur_out ))
fi

# Atomic state write to prevent corruption on frequent (300 ms) invocations
tmp_file="${state_file}.tmp.$$"
printf '%d %d %d %d\n' "$cur_in" "$cur_out" "$acc_in" "$acc_out" > "$tmp_file"
mv "$tmp_file" "$state_file"

LC_ALL=C awk -v i="$acc_in" -v o="$acc_out" '
  function commify(n,   s, r) {
    s = sprintf("%d", n)
    r = ""
    while (length(s) > 3) {
      r = "," substr(s, length(s) - 2) r
      s = substr(s, 1, length(s) - 3)
    }
    return s r
  }
  BEGIN { printf "in: %s | out: %s\n", commify(i), commify(o) }
'
