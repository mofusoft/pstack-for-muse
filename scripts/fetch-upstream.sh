#!/bin/sh
# Fetch the official pstack tree into a scratch area OUTSIDE this repo.
# Sparse + shallow: only the pstack/ folder of cursor/plugins is checked out.
# Re-running refreshes the checkout to the current upstream main; record the
# new commit and version in upstream.lock before regenerating.
set -eu
SCRATCH="${PSTACK_SCRATCH:-/tmp/pstack-upstream-scratch}"
mkdir -p "$SCRATCH"
if [ -d "$SCRATCH/plugins/.git" ]; then
  git -C "$SCRATCH/plugins" sparse-checkout set pstack
  git -C "$SCRATCH/plugins" pull --ff-only
else
  git clone --depth 1 --filter=blob:none --sparse \
    https://github.com/cursor/plugins.git "$SCRATCH/plugins"
  git -C "$SCRATCH/plugins" sparse-checkout set pstack
fi
echo "upstream checkout: $SCRATCH/plugins/pstack"
git -C "$SCRATCH/plugins" rev-parse HEAD
python3 -c "import json;print('pstack version:', json.load(open('$SCRATCH/plugins/pstack/plugin.json'))['version'])"
