From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dwb: 2015-07-07 -> 2016-03-21
Date: Fri, 15 Apr 2016 20:28:27 +0000
Message-ID: <14742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14742
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news everyone! `dwb` is back. CC @pSub 
###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14742
base-commit: b48172ea72f9be2bae7c3a223bc83bf9088d2ec1
