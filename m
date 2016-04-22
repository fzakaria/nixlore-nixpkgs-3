From: "ethanpailes" <ethanpailes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] tomb: init at version 2.2
Date: Fri, 22 Apr 2016 13:15:03 +0000
Message-ID: <14895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14895
X-GitHub-Login: ethanpailes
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

Tomb is a wrapper script for some common encryption tools for
GNU/Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14895
base-commit: 020195ea11c8b5a6b4e813daae2cc24612702d21
