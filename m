From: "valencik" <valencik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lutris: 0.5.2.1 -> 0.5.3
Date: Sun, 08 Sep 2019 03:31:45 +0000
Message-ID: <68293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68293
X-GitHub-Login: valencik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR bumps the version of `lutris` to 0.5.3 which fixes numerous issues (https://github.com/lutris/lutris/releases/tag/v0.5.3), among them hanging installs of GOG games (https://github.com/lutris/lutris/issues/2173).

###### Things done
Modified package locally and tested with `nix-build -A lutris`.
It built successfully and now installs my GOG games without issue :)

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @abbradar @Chiiruno @Infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68293
base-commit: 98d9589819218971a95fd64c172fe5996a9734f5
