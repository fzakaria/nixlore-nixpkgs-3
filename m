From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages.imapnotify: init at 0.4.1
Date: Fri, 16 Mar 2018 15:35:34 +0000
Message-ID: <37179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37179
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'd like to add [imapnotify](https://github.com/a-sk/node-imapnotify) to nixpkgs because it allows the user to be notified by the IMAP server upon new mail (push vs pull). It is a nice addition to isync (which is [already part of nixpkgs](https://github.com/NixOS/nixpkgs/blob/df77869ad095e615eab628bf8dd75bbb13a4d574/pkgs/tools/networking/isync/default.nix)). Also I could not find another tool providing this kind of functionality within nixpkgs. If there is anything missing, please let me know.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37179
base-commit: 8c521f45510f9bd610d9fc4ce55ebc2d9211918c
