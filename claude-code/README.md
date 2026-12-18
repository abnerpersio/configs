## Claude Code

Status line do Claude Code usando [ccstatusline-usage](https://github.com/pcvelz/ccstatusline-usage).

Linha 1: nome do repositório (widget `git-root-dir`, sem o `.../` do `current-working-dir`) branch git sem ícone e nome da sessão ou do agente (`session_name`, com fallback para `agent.name`; some se não houver nome). Fora de um repositório git, os widgets git ficam ocultos e um `custom-command` mostra o nome da pasta atual. O comando é um one-liner em Node (lê o `cwd` do JSON da status line e testa `git rev-parse`), para funcionar igual no macOS (`sh`) e no Windows (`cmd.exe`). Linha 2: uso da sessão e da semana, timer de reset, modelo e ID da sessão.

### Instalação

1. Copie a configuração do ccstatusline:

```bash
mkdir -p ~/.config/ccstatusline
cp ccstatusline/settings.json ~/.config/ccstatusline/settings.json
```

2. Adicione a status line no `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "npx -y ccstatusline-usage@latest"
  }
}
```

3. Para editar o layout, rode `npx -y ccstatusline-usage@latest` num terminal fora do Claude Code. Isso abre a interface de configuração.
