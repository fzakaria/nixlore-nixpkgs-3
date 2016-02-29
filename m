From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zotero: patch firefox xpi loading
Date: Mon, 29 Feb 2016 18:18:25 +0000
Message-ID: <13577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13577
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS / OSX / Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue with plugin loading in Zotero

cc @ttuegel 

---

_Please note, that points are not mandatory, but rather desired._

Not sure this actually needs merging since this is merged in FF45, due in about 7 days or something. But it is still a nice thing to be able to use plugins in zotero standalone, if this is merged then after the the FF45 update this can be reverted.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13577
base-commit: 9af50a2e7d735b4a024cb91e2bf720341675031f
