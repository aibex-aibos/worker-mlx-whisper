#!/usr/bin/env bash
# setup of worker-mlx-whisper (AIBOS spec 07, kind: script).
# Builds a venv in $AIBOS_WORKER_DIR, installs worker/requirements.lock with hashes and
# without dependency resolution, and provides bin/mlx-whisper-python (link to the venv's python3).
set -euo pipefail

: "${AIBOS_WORKER_DIR:?AIBOS_WORKER_DIR is not set}"
: "${AIBOS_PACKAGE:?AIBOS_PACKAGE is not set}"

if [ "$(uname -s)" != "Darwin" ] || [ "$(uname -m)" != "arm64" ]; then
    echo "*** worker-mlx-whisper needs a Mac with Apple Silicon (found $(uname -s) $(uname -m))" >&2
    exit 1
fi

py=""
for cand in python3.13 python3.12 python3.11 python3; do
    if command -v "$cand" >/dev/null 2>&1 \
       && "$cand" -c 'import sys, venv; sys.exit(0 if sys.version_info >= (3, 11) else 1)' 2>/dev/null; then
        py="$(command -v "$cand")"
        break
    fi
done
if [ -z "$py" ]; then
    echo "*** worker-mlx-whisper needs python3 >= 3.11 with venv in the PATH" >&2
    exit 1
fi
echo "python: $py ($("$py" -c 'import platform; print(platform.python_version())'))"

"$py" -m venv "$AIBOS_WORKER_DIR"
"$AIBOS_WORKER_DIR/bin/python3" -m pip install -q --disable-pip-version-check \
    --require-hashes --no-deps -r "$AIBOS_PACKAGE/worker/requirements.lock"
ln -s python3 "$AIBOS_WORKER_DIR/bin/mlx-whisper-python"
