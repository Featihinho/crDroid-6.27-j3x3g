#!/usr/bin/env bash
# Apply, check, or revert crDroid 6.27 (Android 10) patches for j3x3g
# Usage:
#   bash apply-patches.sh /path/to/crdroid-source            # Apply patches
#   bash apply-patches.sh /path/to/crdroid-source --check    # Dry-run check
#   bash apply-patches.sh /path/to/crdroid-source --revert   # Revert patches

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH_DIR="$SCRIPT_DIR/patches"
TOP_DIR=""
MODE="apply"

for arg in "$@"; do
  case "$arg" in
    --apply)  MODE="apply" ;;
    --check)  MODE="check" ;;
    --revert) MODE="revert" ;;
    -h|--help)
      sed -n '2,6p' "$0"
      exit 0
      ;;
    *)
      if [ -z "$TOP_DIR" ]; then
        TOP_DIR="$arg"
      else
        echo "Unexpected argument: $arg" >&2
        exit 1
      fi
      ;;
  esac
done

TOP_DIR="${TOP_DIR:-$PWD}"
TOP_DIR="$(cd "$TOP_DIR" && pwd)"

if [ ! -d "$PATCH_DIR" ]; then
  echo "Patch directory not found: $PATCH_DIR" >&2
  exit 1
fi

mapfile -t PATCHES < <(find "$PATCH_DIR" -type f -name '*.patch' | sort)
echo "Source root : $TOP_DIR"
echo "Patch count : ${#PATCHES[@]}"
echo "Mode        : $MODE"
echo ""

OK=0
SKIP=0
FAIL=0

for patch in "${PATCHES[@]}"; do
  rel="${patch#"$PATCH_DIR"/}"
  repo="${rel%.patch}"
  repo_dir="$TOP_DIR/$repo"

  if [ ! -d "$repo_dir" ]; then
    echo "[MISSING] $repo"
    FAIL=$((FAIL + 1))
    continue
  fi

  case "$MODE" in
    revert)
      if git -C "$repo_dir" apply --reverse --check "$patch" 2>/dev/null; then
        git -C "$repo_dir" apply --reverse "$patch"
        echo "[REVERTED] $repo"
        OK=$((OK + 1))
      else
        echo "[SKIP] $repo (not applied)"
        SKIP=$((SKIP + 1))
      fi
      ;;
    check)
      if git -C "$repo_dir" apply --reverse --check "$patch" 2>/dev/null; then
        echo "[ALREADY APPLIED] $repo"
        SKIP=$((SKIP + 1))
      elif git -C "$repo_dir" apply --check "$patch" 2>/dev/null; then
        echo "[READY] $repo"
        OK=$((OK + 1))
      else
        echo "[CONFLICT] $repo"
        FAIL=$((FAIL + 1))
      fi
      ;;
    apply)
      if git -C "$repo_dir" apply --reverse --check "$patch" 2>/dev/null; then
        echo "[SKIP] $repo (already applied)"
        SKIP=$((SKIP + 1))
      elif git -C "$repo_dir" apply --check "$patch" 2>/dev/null; then
        git -C "$repo_dir" apply "$patch"
        echo "[APPLIED] $repo"
        OK=$((OK + 1))
      else
        echo "[FAILED] $repo (conflict)"
        FAIL=$((FAIL + 1))
      fi
      ;;
  esac
done

echo ""
echo "Done ($MODE): $OK processed, $SKIP skipped, $FAIL failed."
[ "$FAIL" -eq 0 ]
