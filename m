From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Update and add some Octoprint plugins
Date: Thu, 13 Feb 2020 21:02:55 +0000
Message-ID: <80057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80057
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted these packages

###### Things done

Added ABL_Expert, GcodeEditor, and SimpleEmergencyStop.
Updated PrintTImeGenius to latest version.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

@gebner
@abbradar
@peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80057
base-commit: 90ca2a49a0f1b8f32c4cc551a013ded95b057995
