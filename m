From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] archiveopteryx: override specific build settings instead of PREFIX (15.09)
Date: Thu, 10 Mar 2016 03:30:38 +0000
Message-ID: <13805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13805
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform: Linux
- [x] Tested execution of binary files: `archiveopteryx`, `aox`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Cherry-picking from https://github.com/NixOS/nixpkgs/pull/13708

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13805
base-commit: b16a7b707198fc0b3cb5fd1c6f222f41a4dc6410
