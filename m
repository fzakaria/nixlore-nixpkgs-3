From: "chip4" <chip4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodePackages.snowpack: init at 2.0.3
Date: Thu, 30 Apr 2020 02:23:41 +0000
Message-ID: <86371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86371
X-GitHub-Login: chip4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds [Snowpack](https://github.com/pikapkg/snowpack). Snowpack is a command line utility like bower or npm to manage dependencies. It is meant to be installed globally, so it fits as a nodePackage package.

I followed the directions at https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md which resulted in updating all the packages to the latest versions on npm. I made that a separate commit in case those changes aren't desired as part of adding this new package.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86371
base-commit: 2c1a5919c0eb926051fa96e4eb32d32de0f5cc2a
