# txtbench

A Markdown editor for writing a draft together with Claude. You write, edit and comment in the app. Claude Code sees what you changed and answers in the same draft, with suggestions you accept or reject.

![A draft in txtbench: the text by Claude in blue, a suggested change, and comments beside the text](screenshot.png)

- **See who wrote what:** Claude's words have their own colour, yours stay plain.
- **Suggestions and comments** sit beside the text. Write `@claude` in a comment, or press Ctrl+Enter, and Claude answers.
- **Looks like a page, stays Markdown:** formatting shows as you type, and your drafts are ordinary `.md` files in your own folders.
- **History:** go back to any earlier version.

This repository has the downloads. The source code is not public.

## Install (Linux)

```bash
curl -fsSL https://raw.githubusercontent.com/CR0CKER/txtbench-releases/main/install.sh | bash
```

It installs for your user only, into `~/.local`, and needs no root. Afterwards txtbench is in your app launcher.

**You need:**

- Linux on x86_64 or arm64 with glibc 2.36 or newer: Debian 12, Ubuntu 24.04, Fedora 37, or later.
- WebKitGTK 4.1. If it's missing, the installer tells you the package to install.
- [Claude Code](https://code.claude.com) 2.1.224 or later for everything that involves Claude. If you install Claude Code later, run the command above again so it gets txtbench's plugin.

txtbench is made for GNOME and also runs on other desktops. It has been in use on macOS for weeks too, and a macOS download is planned.

**By hand:** download the archive for your system from [Releases](https://github.com/CR0CKER/txtbench-releases/releases/latest), unpack it, and run `scripts/install.sh --no-build` in its folder.

## Start

Open txtbench: a Welcome draft shows how it works. To work with Claude, open a draft and click the robot at the top right, then **Start Claude here**. Or tell Claude in any Claude Code session to open a draft in txtbench. Already have a chat open? Click the robot, then **Copy Instructions**, and paste them into that chat.

## Update

txtbench looks for a new version once a day and asks before installing it. You can also pick **Check for Updates…** in the ☰ menu, or run `txtbench update`. Each update is checked against a signature before it's installed.

## Privacy

txtbench has no account and no tracking. To look for updates it contacts GitHub, and it sends nothing about you or your drafts. You can turn that off in Settings ▸ Check for updates. When you work with Claude, your draft goes to Anthropic through your own Claude Code.

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/CR0CKER/txtbench-releases/main/install.sh | bash -s -- --uninstall
```

Your drafts stay where they are, and so do their comments and history in `~/.local/state/txtbench`.

## Problems and ideas

Please [open an issue](https://github.com/CR0CKER/txtbench-releases/issues).

## Licence

Free to use, also at work. You may not redistribute or modify it: see [LICENSE](LICENSE). The third-party software, fonts and icons inside have their own licences, listed in `THIRD-PARTY-NOTICES` in each download.
