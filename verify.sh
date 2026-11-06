#!/usr/bin/env bash
# Verify the General Divisor Theorem Challenge/Solution pair.
#
# Default (Lean >= 4.35): uses `lake comparator`, which ships with the toolchain in
# `lean-toolchain`. With `--paranoid` it also replays the solution through every
# external checker bundled with Lean (leanchecker-paranoid, lean4lean, nanoda,
# con-leche, con-ron). Requires `bubblewrap` (`bwrap`), which `lake comparator`
# uses as its sandbox.
#
# Usage:
#   ./verify.sh                      # comparator.json, Lean kernel + all bundled checkers
#   VERIFY_PARANOID=0 ./verify.sh    # Lean kernel only
#   COMPARATOR_CONFIG=Comparator/general_divisor_theorem.json ./verify.sh
#
# Legacy (standalone Comparator, pre-4.35 setups): set COMPARATOR_BIN to the
# standalone `comparator` binary; COMPARATOR_LANDRUN and COMPARATOR_LEAN4EXPORT are
# then passed through as before.
set -euo pipefail

cd "$(dirname "$0")"

CONFIG="${COMPARATOR_CONFIG:-comparator.json}"

lake build
lake build Challenge Solution

if [ -n "${COMPARATOR_BIN:-}" ]; then
  echo "verify.sh: legacy standalone Comparator at $COMPARATOR_BIN" >&2
  COMPARATOR_LANDRUN="${COMPARATOR_LANDRUN:-$HOME/landrun/landrun}" \
  COMPARATOR_LEAN4EXPORT="${COMPARATOR_LEAN4EXPORT:-$HOME/comparator/.lake/packages/lean4export/.lake/build/bin/lean4export}" \
  lake env "$COMPARATOR_BIN" "$CONFIG"
  exit
fi

if ! command -v bwrap >/dev/null 2>&1; then
  echo "verify.sh: bubblewrap (bwrap) is required by lake comparator's sandbox" >&2
  exit 1
fi

if [ "${VERIFY_PARANOID:-1}" = "1" ]; then
  lake comparator --config "$CONFIG" --paranoid
else
  lake comparator --config "$CONFIG"
fi
