## cmux

Configuração do [cmux](https://cmux.com) para trabalhar com uma worktree por sessão, no Mac e na VPS. Precisa do cmux 0.65.2 ou mais novo.

### Instalar no Mac

Num terminal do cmux:

```bash
~/dev/configs/cmux/install.sh
```

Grava `~/.config/cmux/cmux.json` e `~/.config/ghostty/` (com backup do que existia) e cria o link `~/.local/bin/cwt`.

### Dia a dia

| Atalho | O que faz |
|---|---|
| `⌘N` ou `+` | Nova sessão no projeto do workspace atual: pergunta a tarefa e se abre o Claude ou um terminal, e cria a worktree |
| `⌃⌘P` | O mesmo, escolhendo o projeto |
| `⌃⌘I` | Fila de review (`/josue:review-inbox`) |
| `⌃⌘V` | Nova sessão na VPS |
| `⌥⌃⌘N` | Terminal vazio |
| `⌘⇧P` | Todas as ações, inclusive limpar worktrees e os prompts do josue (QA, abrir PR, responder review) |

O que digitar em "Tarefa":

| Texto | Branch | Claude abre com |
|---|---|---|
| `lembretes de pedidos` | `feat/lembretes-de-pedidos` | nada |
| `fix: total errado` | `fix/total-errado` | nada |
| `#42` | `feat/42-...` ou `fix/42-...`, pela label | `/josue:implement-issue 42` |
| `pr 17` | a da PR | `/josue:review-pr 17` |

Depois da tarefa, `Enter` ou `1` abre o Claude e `2` abre um terminal puro, na mesma worktree. No terminal puro, `#42` e `pr 17` só preparam a branch, sem rodar a skill. Para pular a pergunta: `cwt new --claude` ou `cwt new --terminal`.

As worktrees ficam em `.worktrees/<projeto>/`, ao lado do projeto, e partem sempre de `origin/<branch padrão>` atualizado. Os `.env*`, `.dev.vars*` e `.claude/settings.local.json` do checkout principal são copiados, menos em PR de fork, que também não instala dependências. Para copiar outros arquivos ignorados pelo git, liste os padrões num `.worktreeinclude` na raiz do projeto.

`cwt help` mostra os comandos de terminal. As pastas onde ele procura projetos vêm de `CWT_ROOTS` (padrão `~/dev:~/makasi`).

### VPS

O cmux continua no Mac; na VPS rodam tmux, git e Claude Code. As sessões seguem vivas com o Mac fechado.

1. Copie `vps/ssh_config.example` para o `~/.ssh/config`, com o host do Tailscale e o seu usuário. Teste com `ssh vps`.
2. `cwt vps setup` envia o `cwt` e roda o `vps/bootstrap.sh` (Ubuntu/Debian): tmux, gh, Node 22, pnpm, Claude Code e os plugins josue e ponytail.
3. Faça na VPS os passos que o script mostra no fim.

Depois, `⌃⌘V` cria uma sessão, e "VPS: espelhar sessões" (`cwt vps attach`) traz todas as sessões do tmux de volta como workspaces. Esse espelhamento é beta no cmux.
