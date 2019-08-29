From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] starship: 0.12.0 -> 0.13.1
Date: Thu, 29 Aug 2019 17:40:58 +0000
Message-ID: <67712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67712
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New release. New features include nix-shell support.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

nix path-info -S /nix/store/bp3mszps4fwnm6z3kfb5vw2llljrb6r9-starship-0.12.0
/nix/store/bp3mszps4fwnm6z3kfb5vw2llljrb6r9-starship-0.12.0	   36270408

nix path-info -S /nix/store/kb99qf3700zdplnv98q23m4yvh3p1gxd-starship-0.13.1
/nix/store/kb99qf3700zdplnv98q23m4yvh3p1gxd-starship-0.13.1	   36293928

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67712
base-commit: d147d457e5472ae53674636111e21f0d181fec6b
