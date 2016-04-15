From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vis: init vis at 0.2x (nightly)
Date: Fri, 15 Apr 2016 18:15:15 +0000
Message-ID: <14737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14737
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not quite sure how to manage (1). If I get a link on details, I will do that.

This is a current repo checkout of `vis editor` since the last release (v0.2) does not seem to compile correctly on Nix. If there is an alternative mechanism for such packages, I would be happy to update.
###### Things done
- [ ](1) Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Vis editor is a vim like editor.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14737
base-commit: 677e143193926940cad039b49c156feda766fda4
