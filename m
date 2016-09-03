From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git: 2.9.3 -> 2.10.0
Date: Sat, 03 Sep 2016 10:52:11 +0000
Message-ID: <18248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18248
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New version of git released. Expression needs update.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
      (I tried most of my frequently used commands and everything was good. Not an extensive and thorough testing.)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Apologies, my `hub` was outdated and did not pick up the github template automatically. Just added the template manually.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18248
base-commit: 38bd2c442556c0636dec460a201323af99c375a0
