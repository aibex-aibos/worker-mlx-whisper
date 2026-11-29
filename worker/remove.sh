#!/usr/bin/env bash
# remove of worker-mlx-whisper (AIBOS spec 07, kind: script).
# Nothing to do: setup writes only into $AIBOS_WORKER_DIR, which AIBOS deletes itself.
# The model in the Hugging Face cache belongs to the skill that loaded it and stays.
exit 0
