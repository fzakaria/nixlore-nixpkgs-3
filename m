From: "seschwar" <seschwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hunspell-dict-de-any-igerman98: init at 20160407
Date: Mon, 16 May 2016 21:31:30 +0000
Message-ID: <15507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15507
X-GitHub-Login: seschwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The derivation's buildPhase requires `ispell` for which we reuse pull request #3320 by @bennofs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15507
base-commit: 1cc4e03a7c7ab673fbaa56cdff625b1db1ee81af
