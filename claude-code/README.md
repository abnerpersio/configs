## Claude Code

Status line do Claude Code usando [ccstatusline-usage](https://github.com/pcvelz/ccstatusline-usage).

Linha 1: nome do repositório (o principal, mesmo dentro de uma worktree), branch (`⎇`, ou SHA curto se detached), nome da sessão ou do agente (`🤖`, `session_name` com fallback para `agent.name`, cortado em 30 caracteres com `…`; some se não houver nome). Fora de um repositório git, aparece o nome da pasta atual. Linha 2: uso da sessão e da semana, timer de reset da janela de 5h, modelo e, por último, o percentual de contexto em cinza (`brightBlack`).

### Linux, macOS e Windows

O ccstatusline roda cada `custom-command` com `shell: true`, ou seja, `sh` no Linux/macOS e `cmd.exe` no Windows. Por isso todos os comandos são one-liners `node -e "..."` (Node já é requisito do `npx`), sem `jq` nem sintaxe de shell. Eles leem o JSON da status line pelo stdin e rodam o git no `cwd` desse JSON.

Ao editar um comando, o JS dentro das aspas não pode usar `"`, `$`, crase nem `%`, porque `sh` ou `cmd.exe` interpretam esses caracteres. Use aspas simples, `String.fromCharCode(37)` para `%` e escapes `\uXXXX` para emoji.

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
