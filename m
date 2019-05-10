From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neo.map: fix URL
Date: Fri, 10 May 2019 14:33:22 +0000
Message-ID: <61239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61239
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current URL is no longer available, due to the migration from svn to github.

Occurred during testing of https://github.com/fort-nix/nix-bitcoin/pull/48

###### Motivation for this change

https://github.com/NixOS/nixpkgs/pull/60201 seems to have stalled. This PR commits @samsonan-it's fix and @teto's & @matthiasbeyer's suggested changes.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61239
base-commit: 57c45dd0ee76a319e93f019f332cdc493a6b8fdd
