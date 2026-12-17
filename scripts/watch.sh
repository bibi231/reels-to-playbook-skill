#!/usr/bin/env bash
# Download public short videos logged out, build contact sheets and transcripts.
# Usage: OUT=./reels-work ./scripts/watch.sh <url> [<url> ...]
# Needs: yt-dlp, ffmpeg, and whisper (openai-whisper CLI) unless WHISPER_BACKEND=none.
set -u
if [ "$#" -eq 0 ]; then
  echo 'Usage: watch.sh <url> [<url> ...]' >&2
  exit 2
fi
for tool in yt-dlp ffmpeg; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Missing dependency: $tool" >&2
    exit 2
  fi
done
failed=0
OUT="${OUT:-./reels-work}"
MODEL="${WHISPER_MODEL:-small}"
mkdir -p "$OUT"
for url in "$@"; do
  id=$(printf '%s' "$url" | sed -E 's#.*/(reel|reels|p|shorts)/([^/?]+).*#\2#; s#[^A-Za-z0-9_-]#_#g')
  d="$OUT/$id"; mkdir -p "$d"
  # --no-cookies: logged out on purpose
  if ! yt-dlp --no-cookies --no-playlist -q -o "$d/video.%(ext)s" "$url"; then
    echo "NOT WATCHED: $url (download failed)" | tee -a "$OUT/skipped.txt"; failed=1; continue
  fi
  v=$(find "$d" -maxdepth 1 -type f -name 'video.*' ! -name '*.part' -print -quit)
  if [ -z "$v" ] || ! ffmpeg -v error -y -i "$v" -vf "fps=1/2,scale=320:-1,tile=3x3" -frames:v 3 "$d/sheet_%02d.jpg" || ! ffmpeg -v error -y -i "$v" -vn -ac 1 -ar 16000 "$d/audio.mp3"; then
    echo "NOT WATCHED: $url (media processing failed)" | tee -a "$OUT/skipped.txt"; failed=1; continue
  fi
  if [ "${WHISPER_BACKEND:-local}" = "local" ] && command -v whisper >/dev/null; then
    if ! whisper "$d/audio.mp3" --model "$MODEL" --output_format txt --output_dir "$d" >/dev/null 2>&1; then
      echo "TRANSCRIPTION FAILED: $url" | tee -a "$OUT/skipped.txt"; failed=1; continue
    fi
  fi
  echo "ready: $d (sheets, audio, transcript if available)"
done
echo "Read the sheets and transcripts, write the playbook, then delete $OUT."
exit "$failed"
