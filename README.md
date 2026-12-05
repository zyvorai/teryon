<div align="center">

<img src="social/og.png" width="840" alt="TERYON: your Mac mini, wherever you work. Native app window with four panes of a demo workspace." />

# Teryon

### Your Mac mini. Wherever you work.

Shells that outlive your connection. Persistent remote shells over plain OpenSSH, with a TUI, a native desktop app, agent-aware panes, a file browser and an MCP server. Source-available. A 30-day trial is available on request from sales@zyvor.dev; production and any other use needs a paid Order.

<br />

**[Download TERYON 0.25.0](https://github.com/zyvorai/teryon/releases/tag/v0.25.0)** &nbsp;·&nbsp; [Website](https://zyvorai.github.io/teryon/) &nbsp;·&nbsp; [Get started](#start-in-one-command) &nbsp;·&nbsp; [Features](docs/FEATURES.md) &nbsp;·&nbsp; [Client overview (PDF)](docs/TERYON-Client-Overview.pdf)

`TERYON-0.25.0.dmg` · macOS and Linux · notarized DMG · Zyvor Production Licence v2.0

[![Checks](https://github.com/zyvorai/teryon/actions/workflows/ci.yml/badge.svg)](https://github.com/zyvorai/teryon/actions/workflows/ci.yml)
[![License: Zyvor Production Licence v2.0](https://img.shields.io/badge/License-Zyvor_Production_Licence_v2.0-1d1d1f.svg)](LICENSE)
[![Version](https://img.shields.io/github/v/tag/zyvorai/teryon?label=version)](https://github.com/zyvorai/teryon/releases)

</div>

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/teryon-grid-light.jpg">
  <img src="docs/images/teryon-grid-dark.jpg" alt="TERYON desktop app: a file tree, a git log, test output and an assistant waiting for approval, in four panes" width="100%">
</picture>

> **Status: 0.25.0 engineering preview.** Working code, integration tests, tutorials and release automation. It is not a claim of production maturity, universal terminal compatibility, or superiority over established tools. Read [the verification report](docs/TESTING.md) and [known limits](docs/LIMITATIONS.md).

## Why TERYON

TERYON separates the life of your shell from the life of your connection. A per-user service on your Mac mini or Linux host owns the terminals; OpenSSH transports the interface. Disconnect, close the client, or put your laptop to sleep, then reconnect to the same live shells.

| | |
|---|---|
| **Persistent** | Real PTYs on the host. Reattach to the same shells from any client. |
| **Plain OpenSSH** | Your keys, ports, jump hosts and aliases. No new ports, no new accounts. |
| **Native desktop** | A GPU window with pane trees, a command palette, a Finder-like file browser with a syntax-colored Quick Look, and Ports and Host health windows. |
| **Built for agents** | Status chips for Claude Code, Codex, Gemini, aider, Cursor and OpenCode; Git worktrees; a sandbox; an MCP server. |
| **A link that explains itself** | When the connection drops you see the real reason and the next step. |
| **23 themes** | Apple, Mac27, Tokyo Night, Catppuccin, Dracula, Nord and more, with a WezTerm export. |

## See it

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/teryon-palette-light.jpg">
  <img src="docs/images/teryon-palette-dark.jpg" alt="The TERYON command palette over four panes" width="100%">
</picture>

<sub>One slim bar, and the command palette (⌘K) for everything else.</sub>

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/teryon-files-light.jpg">
  <img src="docs/images/teryon-files-dark.jpg" alt="The TERYON file browser sidebar next to four panes" width="100%">
</picture>

<sub>⌘B opens a file browser that follows <code>cd</code>, locally or over SSH. All captures are real macOS captures of a throwaway demo workspace.</sub>

## Start in one command

```bash
teryon            # pick a host and workspace (recents, config, ~/.ssh/config)
teryon setup      # guided first run: tools, SSH hosts, reachability, theme
```

## Download

The notarized `TERYON-<version>.dmg` (macOS; Developer ID signed and notarized by Apple) is on the [releases page](https://github.com/zyvorai/teryon/releases), with its checksum in the `SHA256SUMS-*` file next to it. The 0.25.0 release has no `tar.gz` or `.pkg`; on Linux, build from source (below).

To install on a Mac:

1. Download the `.dmg` and its `SHA256SUMS-*` file into one folder and check it with `shasum -a 256 -c SHA256SUMS-macos-*`.
2. Open the `.dmg` and drag **TERYON** to **Applications**, then open it. It starts with a local `default` workspace.
3. Optional, to use `teryon` in a terminal: from a source checkout run `./scripts/install.sh /Applications/TERYON.app/Contents/MacOS/teryon`, and make sure `~/.local/bin` is on your `PATH`.

To upgrade, quit TERYON, replace the app in Applications (and rerun the script above if you used it). The background daemon keeps your shells running on the old version until it is restarted: `teryon stop local` when no pane is running, or `teryon stop local --force`, which ends them.

## Uninstall

1. If you turned on **Launch at Login** in the menu bar item, turn it off and choose **Quit Menu Item**.
2. Quit TERYON, then stop the daemon. This ends every shell it holds: `teryon stop local --force` (or `/Applications/TERYON.app/Contents/MacOS/teryon stop local --force`).
3. Only if you ran `scripts/install-service.sh` on macOS: `launchctl bootout "gui/$(id -u)/dev.zyvor.teryon"` and `rm ~/Library/LaunchAgents/dev.zyvor.teryon.plist`. On Linux: `systemctl --user disable --now teryon.service` and `rm ~/.config/systemd/user/teryon.service`.
4. Delete the app from Applications, and `~/.local/bin/teryon` if you installed it.
5. To delete your data too (history, snippets, recent workspaces, settings): `rm -rf ~/.teryon ~/.config/teryon`.
6. If you stored an Anthropic API key in the Keychain for **Ask AI**: `security delete-generic-password -s teryon-anthropic`.

On a remote host that you deployed to, run steps 2 to 5 there.

## Build and try locally

Requires Rust (the repository pins 1.94.0 via rust-toolchain.toml), macOS or Linux, and a UTF-8 terminal.

```bash
cargo build --release --locked
./target/release/teryon connect local --workspace hello
```

Build the native desktop app:

```bash
cargo build --release --features desktop --locked
./target/release/teryon desktop local --workspace hello
```

The remote machine only needs the smaller default build. Both builds speak the same protocol. Press **Ctrl+Space**, release, then **?** for help. **Ctrl+Space → d** detaches; your shells remain running. Open the same command again to reattach.

## For coding agents and AI

```bash
claude mcp add teryon -- teryon mcp --allow-write      # durable panes for MCP clients
teryon sandbox -- claude                               # writes limited to this repository
export ANTHROPIC_API_KEY=…; teryon ai "open Calculator"  # or ⌘J in the desktop app
```

See [docs/MCP.md](docs/MCP.md) and [docs/AI.md](docs/AI.md). The sandbox is a guard against mistakes and leaked credentials, not a boundary against a hostile program.

## Connect your MacBook to your Mac mini

1. On the mini, enable **System Settings → General → Sharing → Remote Login** for your user.
2. Establish SSH key authentication and verify the mini's host key using ordinary `ssh` first. TERYON requires a trusted host key and working noninteractive key/agent authentication.
3. Build on the mini and install the binary:

```bash
cargo build --release --locked
./scripts/install.sh ./target/release/teryon
```

4. On your MacBook:

```bash
teryon doctor susant@mini.local
teryon connect susant@mini.local --workspace fluxvm
# If your client was built with the desktop feature:
teryon desktop susant@mini.local --workspace fluxvm
```

Default remote executable: `$HOME/.local/bin/teryon`. Use global `--remote-bin /absolute/path` if necessary. SSH ports, identities, agents, jump hosts, VPN routing, and aliases stay in your existing OpenSSH configuration. TERYON does not bypass firewalls or NAT.

See [the complete Mac mini tutorial](docs/MAC-MINI.md), [every command](docs/CLI.md), and [deployment](docs/DEPLOYMENT.md).

## Website

A static landing page lives in `site/` and deploys to GitHub Pages through `.github/workflows/pages.yml` (set Settings → Pages → Source to "GitHub Actions" once). `site/` is published as is; open `site/index.html` to preview it.

## Features

The full table of implemented behavior is in [docs/FEATURES.md](docs/FEATURES.md); desktop details are in [docs/DESKTOP.md](docs/DESKTOP.md).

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

## Test

```bash
cargo fmt --all --check
cargo clippy --all-targets --all-features --locked -- -D warnings
cargo test --all-targets --all-features --locked
python3 -m pip install -r tests/requirements.txt
python3 scripts/e2e.py --binary target/debug/teryon
```

The Python fixture serves SSH only during tests. Production TERYON has no Python dependency. GitHub Actions runs Rust checks on Linux/macOS and SSH integration on Linux. These workflows are provided; their hosted runs occur after you push the repository.

## Honest persistence guarantees

- A client disconnect does not intentionally terminate remote panes.
- Reconnection needs a reachable mini, a running daemon, and valid SSH authentication.
- A reboot, daemon crash, logout that terminates the service, or power failure can end live processes. Saved layouts recreate shells, not process memory.
- Offline screens are cached; they cannot establish whether remote jobs are still running.
- File transfers and forwarded HTTP/WebSocket connections have their own interruption behavior. A restored tunnel does not restore an existing TCP connection.
- Input acknowledgment means accepted into a bounded daemon queue, not executed or committed by the application.

## Documentation

- [Mac mini walkthrough](docs/MAC-MINI.md)
- [CLI and command palette](docs/CLI.md)
- [Themes and customization](docs/THEMES.md)
- [Architecture and wire protocol](docs/ARCHITECTURE.md)
- [Deployment, upgrades and packaging](docs/DEPLOYMENT.md)
- [Security model](SECURITY.md)
- [Testing and evidence](docs/TESTING.md)
- [Limitations and next milestones](docs/LIMITATIONS.md)
- [Contributing](CONTRIBUTING.md)

[Zyvor Production Licence v2.0](LICENSE) (SPDX `LicenseRef-Zyvor-Production-2.0`; see [NOTICE](NOTICE)). A 30-day trial is available on request from sales@zyvor.dev (a paid evaluation Order at no charge); production and any other use needs a paid Order.

## Support

A 30-day trial is available on request from sales@zyvor.dev (a paid evaluation Order at no charge); production and any other use needs a paid Order under the Zyvor Production Licence v2.0. If it helps you, you can donate any amount you like: <https://rzp.io/rzp/utwdYh3>. A donation is voluntary and supports development and maintenance. It is not a purchase: it buys no support, SLA, features, priority or license, and it is not tax-deductible (Zyvor AI Labs Private Limited is a company, not a charity). Support contracts are separate: [sales@zyvor.dev](mailto:sales@zyvor.dev).
