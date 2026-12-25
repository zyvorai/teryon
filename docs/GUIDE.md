# Using TERYON

Connecting, agents, everyday commands, keys and persistence guarantees.

[Back to the README](../README.md)

## Use it

Open TERYON, or run `teryon connect local --workspace hello` in a terminal. The remote machine only needs the smaller default build. Both builds speak the same protocol. Press **Ctrl+Space**, release, then **?** for help. **Ctrl+Space → d** detaches; your shells remain running. Open the same command again to reattach.

## For coding agents and AI

```bash
claude mcp add teryon -- teryon mcp --allow-write      # durable panes for MCP clients
teryon sandbox -- claude                               # writes limited to this repository
export ANTHROPIC_API_KEY=…; teryon ai "open Calculator"  # or ⌘J in the desktop app
```

See [docs/MCP.md](MCP.md) and [docs/AI.md](AI.md). The sandbox is a guard against mistakes and leaked credentials, not a boundary against a hostile program.

## Connect your MacBook to your Mac mini

1. On the mini, enable **System Settings → General → Sharing → Remote Login** for your user.
2. Establish SSH key authentication and verify the mini's host key using ordinary `ssh` first. TERYON requires a trusted host key and working noninteractive key/agent authentication.
3. Install TERYON on the mini from the release DMG, and link the binary: `mkdir -p ~/.local/bin && ln -sf /Applications/TERYON.app/Contents/MacOS/teryon ~/.local/bin/teryon`.
4. On your MacBook:

```bash
teryon doctor susant@mini.local
teryon connect susant@mini.local --workspace fluxvm
teryon desktop susant@mini.local --workspace fluxvm
```

Default remote executable: `$HOME/.local/bin/teryon`. Use global `--remote-bin /absolute/path` if necessary. SSH ports, identities, agents, jump hosts, VPN routing, and aliases stay in your existing OpenSSH configuration. TERYON does not bypass firewalls or NAT.

See [the complete Mac mini tutorial](MAC-MINI.md), [every command](CLI.md).

## Everyday commands

```bash
teryon sessions mini
teryon panes mini --workspace fluxvm
teryon connect mini --workspace fluxvm --readonly
teryon capture mini --workspace fluxvm --pane 1 > build-output.txt
teryon exec mini --workspace builds --wait -- /usr/bin/uname -a
teryon push mini ./project/ ./project/
teryon pull mini ./results/ ./results/
teryon forward mini 3000:3000 --reconnect
teryon themes --preview
teryon dashboard
teryon import-ssh --dry-run
teryon layout save mini --workspace fluxvm ./fluxvm-layout.json
teryon layout open mini --workspace fresh-fluxvm ./fluxvm-layout.json
```

`mini` can be an OpenSSH alias, or a TERYON config alias created with `teryon init`. Edit the generated config to match your username.

## Keyboard reference

| Prefix: Ctrl+Space, then… | Action |
|---|---|
| `n` | New shell pane |
| `Tab` | Focus next pane |
| `s` | Cycle layout: single, vertical, horizontal, grid |
| `z` | Zoom / unzoom the focused pane |
| `w` | Fuzzy pane switcher |
| `x` | Close focused pane (asks to confirm) |
| `t` | Cycle the built-in themes |
| `:` | Command palette |
| `/` | Search retained output |
| `h` | Retained-output viewer (`y` copies it via OSC 52) |
| `e` | Offline draft editor |
| `?` | Help |
| `d` | Detach without killing shells |
| Ctrl+Space again | Send NUL to the remote program |

In the native desktop app, use the visible controls or **⌘K** (macOS) / **Ctrl+Shift+K** (Linux) for the command palette. **⌘D** creates a pane and **⌘F** opens output search on macOS.

## Honest persistence guarantees

- A client disconnect does not intentionally terminate remote panes.
- Reconnection needs a reachable mini, a running daemon, and valid SSH authentication.
- A reboot, daemon crash, logout that terminates the service, or power failure can end live processes. Saved layouts recreate shells, not process memory.
- Offline screens are cached; they cannot establish whether remote jobs are still running.
- File transfers and forwarded HTTP/WebSocket connections have their own interruption behavior. A restored tunnel does not restore an existing TCP connection.
- Input acknowledgment means accepted into a bounded daemon queue, not executed or committed by the application.

## Documentation

- [Mac mini walkthrough](MAC-MINI.md)
- [CLI and command palette](CLI.md)
- [Themes and customization](THEMES.md)
- [Security model](../SECURITY.md)
- [Limitations and next milestones](LIMITATIONS.md)
