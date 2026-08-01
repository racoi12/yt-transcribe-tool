#!/usr/bin/env bash
# Descarga audio+subs de YouTube y transcribe con whisper (timestamps por palabra),
# listos para cargar en index.html.
# Uso: transcribe.sh <url> [modelo] [idioma]
set -euo pipefail

URL="${1:?Uso: transcribe.sh <url> [modelo] [idioma]}"
MODEL="${2:-small}"
LANG="${3:-es}"
OUTDIR="${OUTDIR:-$HOME/transcripciones/$(date +%Y%m%d_%H%M%S)}"

mkdir -p "$OUTDIR"
cd "$OUTDIR"

echo "==> Subtítulos nativos de YouTube..."
yt-dlp --skip-download --write-sub --write-auto-sub \
  --sub-lang "es,es-AR,es-419,es-ES" --convert-subs srt \
  -o "youtube_sub.%(ext)s" "$URL" || true

echo "==> Descargando audio..."
yt-dlp -x --audio-format mp3 -o "audio.%(ext)s" "$URL"

echo "==> Transcribiendo con whisper (modelo=$MODEL, idioma=$LANG, word_timestamps)..."
whisper audio.mp3 --model "$MODEL" --language "$LANG" \
  --word_timestamps True --output_format json --output_dir "$OUTDIR"

echo "==> Listo. Abrí index.html y cargá:"
echo "    audio: $OUTDIR/audio.mp3"
echo "    json:  $OUTDIR/audio.json"
[[ -f youtube_sub.es.srt ]] && echo "    (subs de YouTube en: $OUTDIR/youtube_sub.es.srt — pasalo por 'grep -v \"\\-\\->\" | grep -vE \"^[0-9]+\\$\"' para texto plano)"
