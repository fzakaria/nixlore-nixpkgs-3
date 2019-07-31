From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] parity: 2.4.9 -> 2.5.5, parity-beta: 2.5.4 -> 2.6.0
Date: Wed, 31 Jul 2019 08:20:27 +0000
Message-ID: <65628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65628
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update `parity` and `parity-beta` to the latest releases.

- https://github.com/paritytech/parity-ethereum/releases/tag/v2.5.5
- https://github.com/paritytech/parity-ethereum/releases/tag/v2.6.0

**Note**: This PR depends on #65385. We need the commit [`626ccd7`](https://github.com/NixOS/nixpkgs/commit/626ccd7121adad49e605f310cb5e557fc5265c57) to build `parity-beta`.
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @akru

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65628
base-commit: 511c57a4cee2239cc2a16704a71fb3384f5fccf7
