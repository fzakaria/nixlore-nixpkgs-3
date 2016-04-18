From: "bradediger" <bradediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] makemkv: 1.9.9 -> 1.9.10
Date: Mon, 18 Apr 2016 15:47:59 +0000
Message-ID: <14804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14804
X-GitHub-Login: bradediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is broken on master, as the 1.9.9 tarballs disappeared from upstream.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/14804
base-commit: c7f9b6c440fcbe7ca02d92de0c64c31188a45638
