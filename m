From: "stokasto" <stokasto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_geeqie:_1.1_->_1.2.3_update_package_version_and_use?= =?utf-8?q?_the_new_source_lo=E2=80=A6?=
Date: Fri, 15 Apr 2016 06:40:20 +0000
Message-ID: <14715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14715
X-GitHub-Login: stokasto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I bumped geeqie to the newest release since the version in the nixpkgs repo was quite old.
The reasons for not updating it (a bug in 1.2) are no longer an issue and it makes sense to update now since the upstream webpage as well as source tarball location changed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14715
base-commit: ff44872c777cf0bf12c907e7f6a5d76acb0f8fb2
