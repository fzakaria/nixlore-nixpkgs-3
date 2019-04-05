From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] herwig: 7.1.4 -> 7.1.5
Date: Fri, 05 Apr 2019 03:36:12 +0000
Message-ID: <58992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58992
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thepeg: 2.1.4 -> 2.1.5

###### Motivation for this change

* Herwig 7.1.5 release: 2019-04-04
  * Add option of producing partons on physically mass shell after the parton shower
   to allow the string model to be used to hadronize events
  * Fixes for template issues and compiler warnings for gcc8,9, icc and clang
  * Various minor fixes
* ThePEG-2.1.5 release: 2019-04-04
  * Improvements to template instantiation with gcc9 and icc T23
  * Changes for compilation with gcc8,9, icc and clang

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58992
base-commit: 4aeafc6b63fbf9b0207ce51a3bbf0bc81c807115
