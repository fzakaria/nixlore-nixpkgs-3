From: "AXDOOMER" <AXDOOMER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chocolate-doom: 2.3.0 -> 3.0.0
Date: Fri, 24 Apr 2020 06:47:34 +0000
Message-ID: <85917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85917
X-GitHub-Login: AXDOOMER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've updated Chocolate-Doom as it has not been updated for a while. Chocolate-Doom 3.0 now uses SDL2 instead of the original SDL.

Chocolate-Doom has the same build system as Crispy-Doom, so the configuration file was modified to reflect what can be seen in [crispy-doom's config file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/crispy-doom/default.nix).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85917
base-commit: 3fe7332383518244afb5edd443ed12e1e321cdaa
