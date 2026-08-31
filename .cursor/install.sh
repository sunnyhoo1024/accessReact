#!/usr/bin/env bash
# Idempotent dependency install for the multi-repo workspace.
# Primary repo (accessReact) uses yarn; the sibling Vue repos use pnpm.
# Sibling repos are only installed when they are checked out.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REACT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
REPOS_DIR="$(cd "$REACT_DIR/.." && pwd)"

echo "== Installing accessReact (yarn) =="
cd "$REACT_DIR"
yarn install --frozen-lockfile

for repo in Vue3TS vuePlus; do
  if [ -d "$REPOS_DIR/$repo" ]; then
    echo "== Installing $repo (pnpm) =="
    cd "$REPOS_DIR/$repo"
    pnpm install --frozen-lockfile
  else
    echo "== Skipping $repo (not checked out) =="
  fi
done

echo "== Install complete =="
