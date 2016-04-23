From: "makkus" <makkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] seafile-*: 4.4.2 -> 5.0.7
Date: Sat, 23 Apr 2016 01:54:59 +0000
Message-ID: <14913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14913
X-GitHub-Login: makkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done (see comment below)
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Comment on sandboxing: could not get that to work with chroot, was getting a chroot permission error. I don't think that is package related. But this is my first nix package, so I might well be wrong.

Also updated dependencies:
ccnet: 1.4.2 -> 5.0.7
libsearpc: 1.2.2 -> 3.0.7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14913
base-commit: 23f3d86a3be8188a7623fe74727e8c842d01e633
