From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs25pre: 25.0.50-1b5630e -> 25.0.92
Date: Tue, 05 Apr 2016 07:37:33 +0000
Message-ID: <14467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14467
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @chaoflow @lovek323 @peti @the-kenny @jwiegley @NicolasPetton

---

If this pull request is ok, I propose to prepare another one that refactors emacs 24 and 25 derivations so duplication of code is avoided.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14467
base-commit: 9fc2dfabfd489d5cbe521bafc9485ba44cfb8a01
