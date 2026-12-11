#!/usr/bin/env bash
# Prints the bonsai statusline badge from the mode flag file.
state="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/.bonsai-active"
[ -f "$state" ] || exit 0
mode=$(tr -d '[:space:]' < "$state")
# Only print known modes: the flag file is plain text and could carry terminal escapes.
case "$mode" in lite|full|ultra) ;; *) exit 0 ;; esac
if [ "$mode" = "full" ]; then
  printf '[BONSAI]'
else
  printf '[BONSAI:%s]' "$(printf '%s' "$mode" | tr '[:lower:]' '[:upper:]')"
fi
