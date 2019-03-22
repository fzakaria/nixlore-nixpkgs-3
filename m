From: "mkgvt" <mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Py-radix: init at v0.10.0
Date: Fri, 22 Mar 2019 20:04:17 +0000
Message-ID: <58145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58145
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Packaged py-radix library for inclusion in nixpkgs.

###### Things done

Created pkgs/development/python-modules/py-radix/default.nix.
Modified pkgs/top-level/python-packages.nix.
Built against: Python 2.7, 3.5, 3.6, 3.7
Tested user installation: nix-env -i python36.pkgs.py-radix

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58145
base-commit: 60a09a9dcc41bc92478a52fa6c05a2074b943f8c
