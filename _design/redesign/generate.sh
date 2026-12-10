#!/bin/zsh
# Draws one tile mascot from PROMPTS.md with Codex's built-in image tool: generate.sh <name>
set -u
cd "$(dirname "$0")"
name="$1"; out="raw/$name.png"
log=$(mktemp)
env -u CLAUDE_CODE_SESSION_ID -u SLIME_SESSION_ID codex exec -s workspace-write --skip-git-repo-check -C "$PWD" "Use your built-in image generation tool (not code, not SVG, not a script) to create exactly one image and save it as $out. Do not modify any other file. The image prompt is the 'Shared' section of PROMPTS.md plus its '$name' section: read that file and follow it exactly. The attached picture is the character reference; stay on model. When done print the saved path, pixel size and whether it has an alpha channel. If you cannot generate images or hit a usage limit, say so plainly and stop." -i raw/ref-mascots.png < /dev/null > "$log" 2>&1
[[ -f "$out" ]] && echo "wrote $out" || { echo "FAILED $name: $(tail -3 $log)"; exit 1; }
