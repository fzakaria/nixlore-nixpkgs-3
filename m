From: "jljox" <jljox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] par: init at 1.5.2
Date: Fri, 05 Aug 2016 05:16:20 +0000
Message-ID: <17522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17522
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This an initial derivation. It's a dependency to working with Haskell using Vim.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X ] NixOS
  - [ ] OS X
  - [ X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X ] Tested execution of all binary files (usually in `./result/bin/`)
- [ X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
## Opened https://github.com/NixOS/nixpkgs/issues/17521

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17522
base-commit: f7f8de64f49b14979efd2f6519f297dc5341d908
