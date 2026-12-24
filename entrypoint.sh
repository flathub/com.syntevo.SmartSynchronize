#!/usr/bin/env bash

set -o errexit -o nounset -o pipefail

if [[ "${SMARTSYNCHRONIZE_DEBUG_ENABLED:-}" == "true" ]]; then
  printf "TMPDIR: %s\n" "${TMPDIR:-}"
  printf "XDG_CURRENT_DESKTOP: %s\n" "${XDG_CURRENT_DESKTOP:-}"
  printf "XDG_SESSION_TYPE: %s\n" "${XDG_SESSION_TYPE:-}"
fi

exec env "/app/bin/smartsynchronize.sh" "$@"
