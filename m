From: "derchrisuk" <derchrisuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hhvm: 3.12.1 -> 3.15.0
Date: Sun, 11 Sep 2016 08:48:51 +0000
Message-ID: <18508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18508
X-GitHub-Login: derchrisuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package claimed to be updated to 3.14.5, but git rev was still pointing to 3.12.1
Instead of updating to the correct 3.12.1 rev, I updated package to latest 3.15.0
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18508
base-commit: 2b0eace6cf021eed7123fb828483a00c95796829
