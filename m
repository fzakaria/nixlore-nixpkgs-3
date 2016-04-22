From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: obey NIX_BUILD_CORES for make invocation
Date: Fri, 22 Apr 2016 06:41:44 +0000
Message-ID: <14887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14887
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fixes #14886

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14887
base-commit: 4aeb48cc22bee820f914e356828ba92060ca4a7e
