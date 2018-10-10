From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] pythonPackages.azure-* refactor move to python-modules (no version change)
Date: Wed, 10 Oct 2018 16:37:27 +0000
Message-ID: <48161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48161
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No versions or build instructions were changed only moved to python-modules (unless to add python 3 compatibility).

###### Things done

pythonPackages.azure: refactor move to python-modules 

pythonPackages.azure-common: refactor move to python-modules 

pythonPackages.azure-mgmt-common: refactor move to python-modules 

pythonPackages.azure-mgmt-compute: refactor move to python-modules 

pythonPackages.azure-mgmt-network: refactor move to python-modules 

pythonPackages.azure-nspkg: refactor move to python-modules 

pythonPackages.azure-mgmt-storage: refactor move to python-modules 

pythonPackages.azure-storage: refactor move to python-modules 

pythonPackages.azure-servicemanagement-lagacy: refactor move to python-modules

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48161
base-commit: e79623115f1ad5736154f7ef36b21cac84eab29b
