From: "MelleB" <MelleB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Doc: Minor fix for python virtualenv example in nix-shell
Date: Wed, 19 Sep 2018 19:07:24 +0000
Message-ID: <46909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46909
X-GitHub-Login: MelleB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #43737

Based on suggestion mentioned in https://github.com/NixOS/nixpkgs/issues/39558#issuecomment-395429328

###### Motivation for this change
Took me some time to fix this, hope this helps someone else.

###### Things done
- Added single line to FAQ section in documentation

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46909
base-commit: 6e4c666a671a5df1d9a385280fcc133700e2b841
