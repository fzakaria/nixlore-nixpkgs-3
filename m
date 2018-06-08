From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrainsjdk: 152b1136.20 -> 152b1248.6
Date: Fri, 08 Jun 2018 14:00:39 +0000
Message-ID: <41696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41696
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current version of `jetbrainsjdk` in nixpkgs causes some issues with JetBrains IDEs (only tested with IntelliJ IDEA, wouldn't be surprised if the issue is in others too) where context (right click) menus open as a separate window in the middle of the screen on tiling window managers (only tested on bspwm). Updating the JetBrains JDK resolves this issue.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41696
base-commit: 94b62ba4f19020493f0db526652a557d757c1226
