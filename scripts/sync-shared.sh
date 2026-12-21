#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
expected=7d8c56f46ed57d808159634e1830d255c21cf409
[[ "$(git -C shared rev-parse HEAD)" = "$expected" ]] || { echo 'Unsupported shared revision' >&2; exit 1; }
for patch in "$PWD/patches/shared-network-compat.patch" "$PWD/patches/shared-personal-profiles.patch"; do
  if git -C shared apply --reverse --check "$patch" 2>/dev/null; then continue; fi
  git -C shared apply --check "$patch"
  git -C shared apply "$patch"
done
