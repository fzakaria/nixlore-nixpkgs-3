From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yubikey-manager-gui: revert part of 2e359d9
Date: Thu, 30 May 2019 16:01:51 +0000
Message-ID: <62261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62261
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #62210 by reverting part of 2e359d9.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
@Ma27 I would like your take on this since you cleaned up #55587 with the aforementioned commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62261
base-commit: f3eaa070aa314727948998665f2a3ce00610cb0c
