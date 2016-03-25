From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mgba: 0.3.1 -> git 20160325
Date: Fri, 25 Mar 2016 17:21:25 +0000
Message-ID: <14205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14205
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux - NixOS x86_64
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @MP2E 
###### More

I have made it on git because the 0.4.0 release doesn't compile (gcc
complains with an error in Window.cpp: "isnan is not defined on this
scope"). The error automagically disappears on mgba's git HEAD.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14205
base-commit: 511ad5e5bfe1b29e56f0b15f15732c7c8c8e6ef1
