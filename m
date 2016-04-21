From: "drewkett" <drewkett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scrapy: init at 1.0.5
Date: Thu, 21 Apr 2016 22:12:22 +0000
Message-ID: <14878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14878
X-GitHub-Login: drewkett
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

This adds scrapy and a couple of dependent python packages. I couldn't figure out how to build it using the sandbox, since its a part of the python-packages.nix file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14878
base-commit: 38aa457f9a9cac462a9c952f459631b0ebf951a5
