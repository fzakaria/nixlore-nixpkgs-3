From: "NikolaMandic" <NikolaMandic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] simpleai: init at 0.7.11
Date: Sat, 23 Apr 2016 01:47:13 +0000
Message-ID: <14912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14912
X-GitHub-Login: NikolaMandic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x ] NixOS
  - [ ] OS X
  - [ ] Linux
- [x ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
## tested with `nix-shell --pure` and importing the thing

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14912
base-commit: d6ff9bbe44136ef90053b7f479f1b80c05a89ac7
