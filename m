From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fpc: 3.0.0 -> 3.0.4; lazarus: 1.8.4 -> 2.0.6
Date: Wed, 01 Apr 2020 20:49:58 +0000
Message-ID: <84033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84033
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upgrading very old FreePascal and Lazarus packages

###### Things done

**Only tested on x86_64. Did not run Lazarus (don't have a system running X at the moment). Did do a reverse dependencies build.**

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`

**NOTE: hedgewars failed to build, matching a failure mentioned in https://github.com/NixOS/nixpkgs/issues/73829**

- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84033
base-commit: b503b2c75f7c5454a0f7acf1494402f5cfec7c10
