From: "scaredmushroom" <scaredmushroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tor-browser-bundle-bin: 9.0.1 -> 9.0.2
Date: Fri, 13 Dec 2019 20:08:51 +0000
Message-ID: <75617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75617
X-GitHub-Login: scaredmushroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updated tor-browser-bundle-bin to current version for security purposes.
Also added myself to the maintainer list as I want to continue to maintain this package.
For that I also added myself to the main maintainer list.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (64/32 bit)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @offline @matejc @doublec @thoughtpolice @joachifm @hax404 @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75617
base-commit: 6242cf6f7b3bc49c2fcdc8c89f72d54083f27a16
