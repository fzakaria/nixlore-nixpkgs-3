From: "nloomans" <nloomans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hakuneko: 1.4.2 -> 5.0.8
Date: Sun, 12 Jan 2020 12:15:12 +0000
Message-ID: <77552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77552
X-GitHub-Login: nloomans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

HakuNeko switched to electron. Since this is the latest release the broken status can be dropped. The original maintainer (@RubenAstudillo) dropped support for the package so I decided to pick it up.

I based this on the simplenote package, and implemented the setuid fix from the slack package.

This is my first contribution to nixpkgs! So all nitpicks are welcome!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77552
base-commit: 57d0c8106cf6da440fe711a4fc46eaa7bcc3e70c
