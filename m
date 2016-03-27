From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Sun, 27 Mar 2016 01:05:14 +0000
Message-ID: <14237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two new packages here:
1. `pkgs.python27Packages.google-app-engine-sdk`
2. `pkgs.google-app-engine-python-sdk`

The first package is just unmodified SDK, useful if all you want to do is import the modules from python code. The second package provides commands to run the app-engine tools (for example, `google-app-engine-python-dev-appserver` to run `dev_appserver.py`).

---
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14237
base-commit: ebf21fd29ee7df613b86f1c4f54873c4d592ba61
