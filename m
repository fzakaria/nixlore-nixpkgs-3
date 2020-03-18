From: "MrKorner" <MrKorner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xfce4-netload-plugin wrong decription patch
Date: Wed, 18 Mar 2020 00:12:08 +0000
Message-ID: <82818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82818
X-GitHub-Login: MrKorner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [n ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [y ] NixOS
   - [n ] macOS
   - [n ] other Linux distributions
- [n ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [n ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [n ] Tested execution of all binary files (usually in `./result/bin/`)
- [n ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [y ] Ensured that relevant documentation is up to date
- [y ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Panel plugin xfce4-netload-plugin has wrong description that says "Battery plugin for Xfce panel" but its not actually battery plugin. The patch I've sent fixes that mistake

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82818
base-commit: bfcb19197b117342da2676652fb5e30fe5323890
