From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME keyboard shortcuts settings incomplete
Date: Sun, 16 Oct 2016 07:50:43 +0000
Message-ID: <19590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19590
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In GNOME keyboard shortcut settings, the list of categories based on https://help.gnome.org/users/gnome-help/stable/keyboard-shortcuts-set.html.en and on my own experience with GNOME on other distros should be:
- Launchers
- Navigation
- Screenshots
- Sound and Media
- System
- Typing
- Universal Access
- Windows

However, only the following categories are available:
- Launchers
- Screenshots
- Sound and Media
- System
- Typing
- Universal Access

So I'm missing Navigation and Windows.
### Steps to reproduce

Install gnome package and use GNOME. Open keyboard settings (press Super, type "keyboard", choose Keyboard). See the list of categories on the left panel.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ nixos-version
17.03pre92039.adfcc2d (Gorilla)
```
- Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.11.4
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre92039.adfcc2d"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19590
