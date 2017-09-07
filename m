From: "tsaeger" <tsaeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncurses: 6.0-20170729 -> 6.0-20170902
Date: Thu, 07 Sep 2017 03:53:18 +0000
Message-ID: <29065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29065
X-GitHub-Login: tsaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Layout issues in tig were noticed with previous ncurses version
within zsh with TERM=xterm-256color.

No issues were observed, under same test conditions,
with 6.0 or 6.0-20170902.

Setting TERM=screen worked for all ncurses versions listed above.

###### Motivation for this change
Layout issues in tig were noticed with previous ncurses version
within zsh with TERM=xterm-256color.

No issues were observed, under same test conditions,
with 6.0 or 6.0-20170902.

Setting TERM=screen worked for all ncurses versions listed above.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29065
base-commit: d38ee5b46c5ca7d479786a4fa40efd53dcd748ec
