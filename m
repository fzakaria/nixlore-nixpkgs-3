From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_heroku:_FIX_for_node_not_found_https://github.com/N?= =?utf-8?q?ixOS/nixpkgs/issu=E2=80=A6?=
Date: Mon, 14 Mar 2016 10:54:33 +0000
Message-ID: <13914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13914
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue https://github.com/NixOS/nixpkgs/issues/10298

cc @aflatter @mirdhyn

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13914
base-commit: 84f33c6edccae85d419639010fba9f6c7c8c7dfd
