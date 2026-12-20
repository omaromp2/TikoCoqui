#!/usr/bin/env bash
# Export the Web build and publish it to Cloudflare Pages.
# Usage: ./publish.sh   (GODOT can point to the Godot console executable)
set -euo pipefail
cd "$(dirname "$0")"

GODOT="${GODOT:-godot}"
PROJECT="tiko-coqui"

rm -rf exp && mkdir exp
touch exp/.gdignore # keep the editor from importing the build's PNGs
"$GODOT" --headless --path . --export-release "Web" exp/index.html
# Pages rejects files over 25 MiB; index.html inflates this in the browser.
gzip -9 exp/index.wasm
npx -y wrangler@latest pages deploy exp --project-name "$PROJECT" --branch main --commit-dirty=true
