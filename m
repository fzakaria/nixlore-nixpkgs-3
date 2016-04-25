From: "swistak35" <swistak35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pws: Init at 1.0.6
Date: Mon, 25 Apr 2016 00:19:12 +0000
Message-ID: <14963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14963
X-GitHub-Login: swistak35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

`pws` is a CLI utility for storing passwords securely. It needs either `xsel` or `xclip` to work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14963
base-commit: ba71263545e7bd4c2b5a280d04621b04407e3c2a
