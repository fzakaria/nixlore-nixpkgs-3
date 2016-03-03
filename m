From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sweethome3d: Improvements
Date: Thu, 03 Mar 2016 05:29:40 +0000
Message-ID: <13632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13632
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More
-  Replace non freedesktop `CAD` desktop category
  by categories taken from debian's desktop item.
  
  This make the desktop items appear under the
  `Graphic` category in DE menus instead of `Others`.
-  Moved to new package icons as specified by
  upstream release notes.
-  Moved to icon name instead of full path to
  a single icon as specified by freedesktop
  specification.
-  Human readable desktop item names.

cc @edwtjo

---

_Please note, that points are not mandatory, but rather desired._
-  Replace non freedesktop `CAD` desktop category
  by categories taken from debian's desktop item.
  
  This make the desktop items appear under the
  `Graphic` category in DE menus instead of `Others`.
-  Moved to new package icons as specified by
  upstream release notes.
-  Moved to icon name instead of full path to
  a single icon as specified by freedesktop
  specification.
-  Human readable desktop item names.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13632
base-commit: 18d43d74f6d3a538bacc6c49d844a2e439cf6cba
