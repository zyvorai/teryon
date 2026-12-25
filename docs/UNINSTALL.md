# Uninstall TERYON

1. If you turned on **Launch at Login** in the menu bar item, turn it off and choose **Quit Menu Item**.
2. Quit TERYON, then stop the daemon. This ends every shell it holds: `teryon stop local --force` (or `/Applications/TERYON.app/Contents/MacOS/teryon stop local --force`).
3. Only if you installed the background service on macOS: `launchctl bootout "gui/$(id -u)/dev.zyvor.teryon"` and `rm ~/Library/LaunchAgents/dev.zyvor.teryon.plist`. On Linux: `systemctl --user disable --now teryon.service` and `rm ~/.config/systemd/user/teryon.service`.
4. Delete the app from Applications, and `~/.local/bin/teryon` if you installed it.
5. To delete your data too (history, snippets, recent workspaces, settings): `rm -rf ~/.teryon ~/.config/teryon`.
6. If you stored an Anthropic API key in the Keychain for **Ask AI**: `security delete-generic-password -s teryon-anthropic`.

On a remote host that you deployed to, run steps 2 to 5 there.
