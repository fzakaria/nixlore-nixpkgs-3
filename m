From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/CODEOWNERS: Add infinisil to idris-modules
Date: Sat, 10 Nov 2018 15:16:44 +0000
Message-ID: <50183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50183
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Am often involved with idris packages.

- https://github.com/NixOS/nixpkgs/pull/50182
- https://github.com/NixOS/nixpkgs/pull/49143
- https://github.com/NixOS/nixpkgs/pull/46410
- https://github.com/NixOS/nixpkgs/pull/43735#pullrequestreview-138303050
- https://github.com/NixOS/nixpkgs/pull/43444
- https://github.com/NixOS/nixpkgs/pull/42861
- https://github.com/NixOS/nixpkgs/pull/42855
- https://github.com/NixOS/nixpkgs/pull/42647
- https://github.com/NixOS/nixpkgs/pull/42621

Also maybe @brainrape and @mpickering are interested in having their names there.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/50183
base-commit: 37918ac73b371ea7a249028c8fd82be436d801bb
