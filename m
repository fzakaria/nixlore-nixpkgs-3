From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coursier: 2.0.0-RC6-4 -> 2.0.0-RC6-18
Date: Thu, 21 May 2020 14:55:31 +0000
Message-ID: <88520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88520
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This updates coursier to latest version.

Release notes can be found here:
https://github.com/coursier/coursier/releases

(Hash for zsh completion hasn't changed between releases)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Pinging maintainers: @adelbertc @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88520
base-commit: 70f6114d817cc76d141b6e793f2617d66632df52
