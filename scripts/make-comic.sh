#!/usr/bin/env bash
# make-comic.sh — turn one idea into a 4-panel comic with Pollinations.
# Usage: ./scripts/make-comic.sh "Pip, a small round robot bee, finds a magic flower" ./out
# Requires: polli CLI logged in (polli auth login), or POLLINATIONS_API_KEY set.
# Cost: ~$0.01 per comic on the default models.
set -euo pipefail

IDEA="${1:-}"
OUT="${2:-./comic}"
TEXT_MODEL="${TEXT_MODEL:-openai/gpt-5.4-nano}"
IMAGE_MODEL="${IMAGE_MODEL:-black-forest-labs/flux.1-schnell}"
STYLE="${STYLE:-flat vector comic panel, bold outlines}"

if [ -z "$IDEA" ]; then
  echo "usage: $0 \"<hero + idea in one sentence>\" [output-dir]" >&2
  exit 1
fi
command -v polli >/dev/null || { echo "polli CLI not found — see https://github.com/pollinations/pollinations/tree/main/packages/polli-cli" >&2; exit 1; }

mkdir -p "$OUT"

# 1. Script (text model)
polli gen text "Write a 4-panel comic script. Story: $IDEA. For each panel give: one short caption (max 10 words) and one visual description (one sentence). Format as Panel 1..4." \
  --model "$TEXT_MODEL" < /dev/null > "$OUT/script.md"
echo "--- script ---"; cat "$OUT/script.md"

# 2. Panels (image model). The hero/style sentence is repeated verbatim in
#    every prompt — that is what keeps the character consistent.
#    Edit HERO below to match your idea, then run again.
HERO="a small round yellow robot bee named Pip with big round eyes and a tiny backpack"
PANELS=(
  "hovering over a field of giant glowing flowers at sunrise"
  "speaking to a giant glowing magic flower at night, the flower petals swirling and projecting a bright painted picture in the air"
  "looking up curiously as several small painted pictures flicker in the night sky above him, one cheerful sun drawing and one worried rain cloud drawing"
  "waving proudly beside a giant glowing magic flower, fresh colorful drawings blooming outward into the night sky"
)
for i in 1 2 3 4; do
  polli gen image "$STYLE, $HERO, ${PANELS[$((i-1))]}" \
    --model "$IMAGE_MODEL" --output "$OUT/panel$i.jpg" < /dev/null
done

# 3. Comic page
cat > "$OUT/index.html" <<HTML
<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<title>Comic — $IDEA</title>
<style>body{font-family:sans-serif;max-width:1100px;margin:2rem auto;padding:0 1rem;text-align:center}
figure{display:inline-block;width:23%;margin:0.5%;vertical-align:top}
img{width:100%;border:2px solid #333}figcaption{margin-top:.4rem;font-size:.95rem}</style>
</head><body><h1>Comic</h1><p>$IDEA</p>
HTML
# captions are read from script.md by hand — fill them in below
for i in 1 2 3 4; do
  echo "<figure><img src=\"panel$i.jpg\" alt=\"Panel $i\"><figcaption>Panel $i</figcaption></figure>" >> "$OUT/index.html"
done
echo "</body></html>" >> "$OUT/index.html"

echo "done: $OUT/script.md $OUT/panel{1..4}.jpg $OUT/index.html"
