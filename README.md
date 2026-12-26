<div align="center">

<img src="docs/assets/hero.svg" width="100%" alt="Teryon: shells that outlive your connection. Persistent remote shells over plain OpenSSH.">

<p align="center"><b>Disconnect, sleep the laptop, come back: same shells, same processes.</b></p>

[![Release](https://img.shields.io/github/v/release/zyvorai/teryon?label=release&color=0071e3)](https://github.com/zyvorai/teryon/releases)
[![License: Zyvor Production Licence v2.0](https://img.shields.io/badge/license-Zyvor_Production_Licence_v2.0-0071e3)](LICENSE)

[Quickstart](#quickstart) &nbsp;·&nbsp; [Website](https://zyvorai.github.io/teryon/) &nbsp;·&nbsp; [Guide](docs/GUIDE.md) &nbsp;·&nbsp; [Features](docs/FEATURES.md)

</div>

Persistent remote shells over plain OpenSSH, with a TUI, a native desktop app, agent-aware panes, a file browser and an MCP server.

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

<table>
<tr>
<td width="50%" valign="top">

**Persistent**<br>
Real PTYs on the host. Reattach to the same shells from any client.

</td>
<td width="50%" valign="top">

**Plain OpenSSH**<br>
Your keys, ports, jump hosts and aliases. No new ports, no new accounts.

</td>
</tr>
<tr>
<td width="50%" valign="top">

**Native desktop**<br>
A GPU window with pane trees, a command palette, a Finder-like file browser with a syntax-colored Quick Look, and Ports and Host health windows.

</td>
<td width="50%" valign="top">

**Built for agents**<br>
Status chips for Claude Code, Codex, Gemini, aider, Cursor and OpenCode; Git worktrees; a sandbox; an MCP server.

</td>
</tr>
<tr>
<td width="50%" valign="top">

**A link that explains itself**<br>
When the connection drops you see the real reason and the next step.

</td>
<td width="50%" valign="top">

**Themes**<br>
342 built in, from Carbon and Mac27 to Tokyo Night, Catppuccin, Dracula and Nord, with a WezTerm export.

</td>
</tr>
</table>

TERYON separates the life of your shell from the life of your connection. A per-user service on your Mac mini or Linux host owns the terminals; OpenSSH transports the interface. Disconnect, close the client, or put your laptop to sleep, then reconnect to the same live shells.

## How it works

```mermaid
flowchart LR
  subgraph you["Where you are"]
    T["TUI"]
    A["desktop app"]
  end
  subgraph host["Mac mini or Linux host"]
    S["teryon per-user service"] --> P["PTYs: shells,<br/>builds, agents"]
  end
  T -- OpenSSH --> S
  A -- OpenSSH --> S
```

## Documentation

| Topic | Pages |
|---|---|
| Use | [Guide](docs/GUIDE.md) · [Uninstall](docs/UNINSTALL.md) · [Mac mini walkthrough](docs/MAC-MINI.md) · [CLI and command palette](docs/CLI.md) |
| Features | [All features](docs/FEATURES.md) · [Desktop](docs/DESKTOP.md) · [Themes](docs/THEMES.md) |
| Agents | [MCP](docs/MCP.md) · [AI](docs/AI.md) |
| Project | [Changelog](CHANGELOG.md) · [Security model](SECURITY.md) · [Limitations](docs/LIMITATIONS.md) · [Client overview (PDF)](docs/TERYON-Client-Overview.pdf) |

## Licence

**Free** on up to 3 nodes for your own use, production included.\
**Free to evaluate** for 60 days on any number of nodes (not for production).\
**Anything else** needs a paid order: [pricing](https://zyvor.dev/pricing) · sales@zyvor.dev

Covered by the [Zyvor Production Licence v2.0](LICENSE) with the
[Free Use Addendum](FREE-USE-ADDENDUM.md). Those files are the terms; this is a summary.
Earlier releases keep the licence they shipped with.
