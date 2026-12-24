#!/usr/bin/env bash
# Prepara uma VPS Ubuntu/Debian para as sessões do cwt. Enviado e executado por "cwt vps setup".
# Pode rodar de novo. Não mexe em firewall, SSH nem Tailscale.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
export PATH="$HOME/.local/bin:$PATH"
command -v apt-get >/dev/null || { echo "Só preparado para Ubuntu/Debian."; exit 1; }
SUDO=sudo
if [[ "$(id -u)" == 0 ]]; then
  SUDO=""
  echo "Aviso: rodando como root. O Claude terá acesso total à VPS; prefira um usuário comum com sudo."
  read -r -p "Continuar como root? [s/N] " a
  [[ "$a" == [sSyY]* ]] || exit 1
fi

$SUDO apt-get update -qq
$SUDO apt-get install -y -qq git tmux curl ca-certificates perl fzf unzip

if ! command -v gh >/dev/null; then
  $SUDO mkdir -p -m 755 /etc/apt/keyrings
  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | $SUDO tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null
  $SUDO chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | $SUDO tee /etc/apt/sources.list.d/github-cli.list >/dev/null
  $SUDO apt-get update -qq
  $SUDO apt-get install -y -qq gh
fi

# O josue pede Node 22 ou mais novo (os hooks rodam em Node).
if ! command -v node >/dev/null || [[ "$(node -p 'process.versions.node.split(".")[0]')" -lt 22 ]]; then
  curl -fsSL https://deb.nodesource.com/setup_22.x | $SUDO bash -
  $SUDO apt-get install -y -qq nodejs
fi
command -v pnpm >/dev/null || $SUDO npm install -g pnpm
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash

mkdir -p "$HOME/.local/bin" "$HOME/dev"
chmod +x "$DIR/bin/cwt"
ln -sf "$DIR/bin/cwt" "$HOME/.local/bin/cwt"
if ! grep -qs 'HOME/.local/bin' "$HOME/.bashrc" "$HOME/.profile"; then
  # shellcheck disable=SC2016
  echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
fi
if [[ -e "$HOME/.tmux.conf" ]]; then echo "$HOME/.tmux.conf já existe: mantido."
else cp "$DIR/vps/tmux.conf" "$HOME/.tmux.conf"; fi

# O josue é clonado pelo GitHub, então o login vem antes do plugin.
gh auth status >/dev/null 2>&1 || gh auth login --hostname github.com --git-protocol https --web
gh auth setup-git
if [[ -z "$(git config --global user.email || true)" ]]; then
  read -r -p "Nome para os commits: " n; git config --global user.name "$n"
  read -r -p "E-mail para os commits: " e; git config --global user.email "$e"
fi
claude plugin marketplace add https://github.com/abnerpersio/josue.git || true
claude plugin install josue@abnerpersio || true
claude plugin marketplace add https://github.com/DietrichGebert/ponytail.git || true
claude plugin install ponytail@ponytail || true

cat <<'TXT'

Falta fazer aqui na VPS, uma vez:
  1. claude                            e entrar com a sua assinatura
  2. cd ~/dev && gh repo clone abnerpersio/<projeto>
  3. criar o .env de cada projeto       (os do Mac não são enviados)
  4. depois da primeira sessão "VPS: nova sessão" pelo cmux:
     ~/.cmux/bin/cmux claude-hook install
     (mostra o status do Claude do tmux na barra lateral do Mac)
TXT
