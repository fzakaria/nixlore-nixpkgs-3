From: "proglodyte" <proglodyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wasm: init at 0.0.1
Date: Wed, 27 Jul 2016 06:00:08 +0000
Message-ID: <17292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17292
X-GitHub-Login: proglodyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To make it easy to run WebAssembly from the command line
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Run WebAssembly from the command line with v8 backend

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17292
base-commit: 381967327ff7e9885a6ebd32b13580a8a95ee5fc
