<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/social/teryon-banner-dark.png">
  <img src="docs/social/teryon-banner-light.png" width="840" alt="Teryon: shells that outlive your connection. Persistent remote shells over plain OpenSSH.">
</picture>

[![Release](https://img.shields.io/github/v/release/zyvorai/teryon?label=release&color=0071e3)](https://github.com/zyvorai/teryon/releases)
[![License: Zyvor Production Licence v2.0](https://img.shields.io/badge/license-Zyvor_Production_Licence_v2.0-0071e3)](LICENSE)

[Quickstart](#quickstart) &nbsp;·&nbsp; [Website](https://zyvorai.github.io/teryon/) &nbsp;·&nbsp; [Guide](docs/GUIDE.md) &nbsp;·&nbsp; [Features](docs/FEATURES.md)

</div>

Persistent remote shells over plain OpenSSH, with a TUI, a native desktop app, agent-aware panes, a file browser and an MCP server. Source-available. Under the [Free Use Addendum](FREE-USE-ADDENDUM.md), evaluation is free for 60 days on any number of nodes (no production use), and use on up to 3 nodes for your own internal operations, production included, is free; beyond that a paid Order is needed.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/teryon-grid-dark.jpg">
  <img src="docs/images/teryon-grid-light.jpg" alt="TERYON desktop app: a file tree, a git log, test output and an assistant waiting for approval, in four panes" width="100%">
</picture>

> **Status: engineering preview.** Working software with tutorials. It is not a claim of production maturity, universal terminal compatibility, or superiority over established tools. Read the [known limits](docs/LIMITATIONS.md).

<a id="download"></a>

## Quickstart

1. From the [latest release](https://github.com/zyvorai/teryon/releases/latest) download `TERYON-<version>.dmg` and its `SHA256SUMS-*` file into one folder, then check it with `shasum -a 256 -c SHA256SUMS-macos-*`. The DMG is Developer ID signed and notarized by Apple.
2. Open the `.dmg` and drag **TERYON** to **Applications**, then open it. It starts with a local `default` workspace.
3. Optional, to use `teryon` in a terminal: run `mkdir -p ~/.local/bin && ln -sf /Applications/TERYON.app/Contents/MacOS/teryon ~/.local/bin/teryon`, and make sure `~/.local/bin` is on your `PATH`.

<a id="start-in-one-command"></a>

```bash
teryon            # pick a host and workspace (recents, config, ~/.ssh/config)
teryon setup      # guided first run: tools, SSH hosts, reachability, theme
```

The release is a macOS download only. Source code is not published.

To upgrade, quit TERYON, replace the app in Applications. The background daemon keeps your shells running on the old version until it is restarted: `teryon stop local` when no pane is running, or `teryon stop local --force`, which ends them.

<a id="why-teryon"></a>

## What you get

| Feature | What it does |
|---|---|
| **Persistent** | Real PTYs on the host. Reattach to the same shells from any client. |
| **Plain OpenSSH** | Your keys, ports, jump hosts and aliases. No new ports, no new accounts. |
| **Native desktop** | A GPU window with pane trees, a command palette, a Finder-like file browser with a syntax-colored Quick Look, and Ports and Host health windows. |
| **Built for agents** | Status chips for Claude Code, Codex, Gemini, aider, Cursor and OpenCode; Git worktrees; a sandbox; an MCP server. |
| **A link that explains itself** | When the connection drops you see the real reason and the next step. |
| **Themes** | Apple, Mac27, Tokyo Night, Catppuccin, Dracula, Nord and more, with a WezTerm export. |

TERYON separates the life of your shell from the life of your connection. A per-user service on your Mac mini or Linux host owns the terminals; OpenSSH transports the interface. Disconnect, close the client, or put your laptop to sleep, then reconnect to the same live shells.

## Uninstall

1. If you turned on **Launch at Login** in the menu bar item, turn it off and choose **Quit Menu Item**.
2. Quit TERYON, then stop the daemon. This ends every shell it holds: `teryon stop local --force` (or `/Applications/TERYON.app/Contents/MacOS/teryon stop local --force`).
3. Only if you installed the background service on macOS: `launchctl bootout "gui/$(id -u)/dev.zyvor.teryon"` and `rm ~/Library/LaunchAgents/dev.zyvor.teryon.plist`. On Linux: `systemctl --user disable --now teryon.service` and `rm ~/.config/systemd/user/teryon.service`.
4. Delete the app from Applications, and `~/.local/bin/teryon` if you installed it.
5. To delete your data too (history, snippets, recent workspaces, settings): `rm -rf ~/.teryon ~/.config/teryon`.
6. If you stored an Anthropic API key in the Keychain for **Ask AI**: `security delete-generic-password -s teryon-anthropic`.

On a remote host that you deployed to, run steps 2 to 5 there.

## Documentation

| Topic | Pages |
|---|---|
| Use | [Guide](docs/GUIDE.md) · [Mac mini walkthrough](docs/MAC-MINI.md) · [CLI and command palette](docs/CLI.md) |
| Features | [All features](docs/FEATURES.md) · [Desktop](docs/DESKTOP.md) · [Themes](docs/THEMES.md) |
| Agents | [MCP](docs/MCP.md) · [AI](docs/AI.md) |
| Project | [Changelog](CHANGELOG.md) · [Security model](SECURITY.md) · [Limitations](docs/LIMITATIONS.md) · [Client overview (PDF)](docs/TERYON-Client-Overview.pdf) |

[Zyvor Production Licence v2.0](LICENSE) (SPDX `LicenseRef-Zyvor-Production-2.0`; see [NOTICE](NOTICE)). Under the [Free Use Addendum](FREE-USE-ADDENDUM.md), evaluation is free for 60 days on any number of nodes (no production use), and use on up to 3 nodes for your own internal operations, production included, is free; beyond that a paid Order is needed.

## Support

Under the [Free Use Addendum](FREE-USE-ADDENDUM.md), evaluation is free for 60 days on any number of nodes (no production use), and use on up to 3 nodes for your own internal operations, production included, is free; beyond that a paid Order is needed. If it helps you, you can donate any amount you like: <https://rzp.io/rzp/utwdYh3>. A donation is voluntary and supports development and maintenance. It is not a purchase: it buys no support, SLA, features, priority or license, and it is not tax-deductible (Zyvor AI Labs Private Limited is a company, not a charity). Support contracts are separate: [sales@zyvor.dev](mailto:sales@zyvor.dev).

## License

**Free, with no order** ([Teryon Free Use Addendum](FREE-USE-ADDENDUM.md)): evaluate on any number of nodes for 60 days (no production use), or run up to 3 nodes, production included. This applies where other text here says a paid order is needed.
