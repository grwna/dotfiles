#!/usr/bin/env bash
LC_ALL=C jq -r '
  [(.context_window.total_input_tokens // 0), (.context_window.total_output_tokens // 0)]
  | @tsv
' | LC_ALL=C awk -F'\t' '{ printf "in: %\x27d | out: %\x27d\n", $1, $2 }'


