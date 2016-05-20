From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ldc-calypso: 0.17.1
Date: Fri, 20 May 2016 11:46:49 +0000
Message-ID: <15574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15574
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Adds a package for `ldc-calypso` a fork of `ldc` that allows automatic wrapping and handling of c++ in d.

Designed as a companion to #15572

I have given this package a lower priority and a copy of the resulting `ldc2` binary called `ldc2-calypso` for disambiguation should `ldc` and `ldc-calypso` packages be used at the same time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15574
base-commit: ca383765661bb5d977546f614d93af281f6a4393
