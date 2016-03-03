From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libconfig: 1.4.9 -> 1.5
Date: Thu, 03 Mar 2016 20:32:39 +0000
Message-ID: <13657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13657
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS / ~~OSX~~ / ~~Linux~~
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Doesn't fix anything… yet, and probably doesn't break anything else, but I'm going to push expression which requires it.

cc @cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13657
base-commit: 9e2eaa27558a68983e0fea69f55c58c259e7c188
