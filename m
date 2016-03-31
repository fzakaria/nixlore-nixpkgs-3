From: "ne0phyte" <ne0phyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] librecad: 2.0.8 -> 2.0.9
Date: Thu, 31 Mar 2016 02:29:47 +0000
Message-ID: <14331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14331
X-GitHub-Login: ne0phyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Updated LibreCAD from 2.0.8 to 2.0.9.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14331
base-commit: 57f4678bbb266496edf122602fe7815ccf77b0d6
