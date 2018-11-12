From: "vincrusher" <vincrusher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Cross-Compiling: alpha-embedded Support Added
Date: Mon, 12 Nov 2018 20:02:53 +0000
Message-ID: <50282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50282
X-GitHub-Login: vincrusher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds support for Embedded systems with DEC Alpha CPUs.

###### Motivation for this change
When trying to cross-compile packages for the alpha-embedded target. It comes to an error.
This code adds support for alpha-embedded targets for cross-compiling.

###### Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/50282
base-commit: cec5d5bffc35632174d120269b88fa72ed4e3182
