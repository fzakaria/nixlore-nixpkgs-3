From: "fsteinel" <fsteinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] thttpd: update from 2.26 to 2.27
Date: Wed, 09 Mar 2016 01:16:28 +0000
Message-ID: <13775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13775
X-GitHub-Login: fsteinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS / OSX / Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

see also #13776 

cc @aszlig

---

_Please note, that points are not mandatory, but rather desired._

from http://www.acme.com/software/thttpd/#releasenotes
 New in version 2.27:
-   Stats syslogs changed from LOG_INFO to LOG_NOTICE.
-   Use memmove() for self-overlapping string copies instead of strcpy().
-   Couple of subroutine name changes for consistency.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13775
base-commit: 8c44d5bea3836ec96a8ea76c8c3466d99ddec182
