From: "micxjo" <micxjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zathura: 0.3.5 -> 0.3.6, girara: 0.2.5 -> 0.2.6
Date: Wed, 20 Apr 2016 02:25:22 +0000
Message-ID: <14837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14837
X-GitHub-Login: micxjo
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
## 

The zathura plugins haven't released new versions but all remain compatible.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14837
base-commit: d99eaf005c1f21fb190fb2aa3f8b2f63218829d8
