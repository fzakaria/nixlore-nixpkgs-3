From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terminology: 0.9.1 -> 1.0.0
Date: Tue, 24 Jan 2017 21:51:50 +0000
Message-ID: <22115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22115
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update terminology to version 1.0.0.

This release introduces the following [changes](https://sourceforge.net/p/enlightenment/mailman/message/35603767/):

 - Bold/Italic support (on by default)
 - Add keybinding shift+home to go to the top of the backlog
 - Add keybinding shift+end to reset scroll
 - Add keybinding shift+left/right to switch between tabs
 - Add keybinding ctrl+alt+t to change terminal's title
 - Add ability to copy links on right-click menu
 - Font size can be changed by escape sequence
 - Rewrite link detection to be more efficient
 - Sanitize SHELL environment variable when using it
 - Fixes on selections
 - Many other fixes

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22115
base-commit: 7673d5932d41a022938ffccf28781a03e3c35ec4
