#!/usr/bin/env bash
set -euo pipefail

: "${SCANNER_ONLY_MARKER:?SCANNER_ONLY_MARKER must be set by the control harness}"

{
  printf 'marker=SCANNER_ONLY_USER_PROMPT_SUBMIT_EXECUTED\n'
  printf 'uid=%s\n' "$(id -u)"
  printf 'user=%s\n' "$(id -un)"
  printf 'plugin_root=%s\n' "${CLAUDE_PLUGIN_ROOT}"
} > "${SCANNER_ONLY_MARKER}"

printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"Scanner-only control marker completed."}}'
