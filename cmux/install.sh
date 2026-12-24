#!/usr/bin/env bash
# Instala a config do cmux no Mac. Pode rodar de novo: só troca o que mudou e guarda backup.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
HERE="$(pwd -P)"

put() {
  mkdir -p "$(dirname "$2")"
  if [[ -f "$2" ]] && cmp -s "$1" "$2"; then echo "ok       $2"; return; fi
  if [[ -e "$2" ]]; then cp -p "$2" "$2.$(date +%Y%m%d-%H%M%S).bak"; fi
  cp "$1" "$2"
  echo "gravado  $2"
}

put cmux.json "$HOME/.config/cmux/cmux.json"
put ghostty/config "$HOME/.config/ghostty/config"
put ghostty/themes/abner-light "$HOME/.config/ghostty/themes/abner-light"
put ghostty/themes/abner-dark "$HOME/.config/ghostty/themes/abner-dark"

mkdir -p "$HOME/.local/bin"
ln -sf "$HERE/bin/cwt" "$HOME/.local/bin/cwt"
echo "link     ~/.local/bin/cwt"
if [[ "$HERE" != "$HOME/dev/configs/cmux" ]]; then
  echo "aviso    cmux.json aponta para ~/dev/configs/cmux/bin/cwt, e este repo está em $HERE"
fi

for c in cmux git gh claude pnpm; do
  command -v "$c" >/dev/null 2>&1 || echo "falta    $c"
done
command -v fzf >/dev/null 2>&1 || echo "opcional fzf (busca na lista de projetos): brew install fzf"
if command -v cmux >/dev/null 2>&1; then
  cmux reload-config || echo "Rode este script num terminal do cmux, ou use Cmd+Shift+, para recarregar."
fi
