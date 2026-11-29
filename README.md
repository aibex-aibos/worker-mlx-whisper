# worker-mlx-whisper

Arbeitspferd von AIbex AIBOS (Typ `worker`, `kind: script`, Version 0.1.0): ein Python mit [mlx-whisper](https://github.com/ml-explore/mlx-examples/tree/main/whisper) 0.4.3 und [PyAV](https://github.com/PyAV-Org/PyAV) für lokale Transkription auf der Apple-GPU. 30 Pakete aus PyPI, installiert mit Hashes, **ohne `torch`**. Das Paket bringt keinen eigenen Code und kein Modell mit; beides liefert der Skill, der es nutzt (z. B. `skill-transkription`).

**Nur Apple Silicon** (Mac mit M1 oder neuer). Auf anderen Rechnern bricht das setup mit einer Meldung ab.

## Holen

**Voraussetzung:** AIbex AIBOS v0.7 ist installiert, und der Vault ist an der Vault-Root mit `aibos --activate v0.7.<n>` gebunden (ein AIBOS-Workspace); `python3` ≥ 3.11 im `PATH`.

```bash
aibos --fetch worker-mlx-whisper
```

Der Plan zeigt das setup-Skript. Es baut ein venv mit dem neuesten `python3.13`, `python3.12`, `python3.11` oder `python3` (≥ 3.11) im `PATH` und installiert `worker/requirements.lock` mit `pip install --require-hashes --no-deps`.

## Aufruf

Über den Weiterleiter `~/.aibos/bin/mlx-whisper-python`, einen Python mit `mlx_whisper`, `av` und `numpy`:

```bash
~/.aibos/bin/mlx-whisper-python -c "import mlx_whisper, av"
```

Das Modell (z. B. `mlx-community/whisper-large-v3-turbo`, etwa 1,5 GB) lädt mlx-whisper beim ersten Lauf über `huggingface_hub` in den Cache von Hugging Face (`~/.cache/huggingface/`, umlenkbar mit `HF_HUB_CACHE`). Dateien liest man mit PyAV und übergibt die Samples als Array; `ffmpeg` im `PATH` ist dann nicht nötig.

## Grenzen

- Ohne `torch`: `mlx_whisper.torch_whisper` (Umwandeln von PyTorch-Modellen) geht nicht; Transkribieren mit fertigen MLX-Modellen schon.
- Ein neues mlx-whisper ist eine neue Version des Pakets.

## Lizenz

Das Paket steht unter der Apache License 2.0 (`LICENSE`, `NOTICE`). mlx-whisper und MLX stehen unter der MIT-Lizenz, PyAV unter BSD-3-Clause; die Wheels von PyAV enthalten Bibliotheken von FFmpeg (LGPL).
