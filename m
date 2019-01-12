From: "fighterhero" <fighterhero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mediathekview: 9 -> 13.2.1
Date: Sat, 12 Jan 2019 14:11:13 +0000
Message-ID: <53845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53845
X-GitHub-Login: fighterhero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Mediathekview has been out of date for a while. The project has its own website now https://mediathekview.de/ (warning its in german). This is my first contribution to nixpkgs so I appologize for any inconvenience in advance. I also know that this is a litte bit of a niche thing. 

###### Things done
Upgrade is from version 9 to 13.2.1. I also took the liberty to switch us to tar, since both releases are available. Further I specified oraclejre, instead of jre to avoid issues.
I kept the maintainer as is.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ x ] NixOS
   - [ ] macOS
   - [ x ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53845
base-commit: b54d9e27cb06a1ffb54587abd016d48a2874b7eb
