From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geant4: Add geant4 license to licenses.nix
Date: Sun, 31 Jul 2016 19:32:09 +0000
Message-ID: <17409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17409
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building `geant4` did fail because of the missing g4sl license attribute in licenses.nix.
###### Things done

Added license to `licenses.nix`.
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This license was left out during the geant4 pull request:
https://github.com/NixOS/nixpkgs/pull/3963

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17409
base-commit: d7f7ef4c2164897f2232c649f48f1a97305b7ecb
