From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ycmd: 2018-09-20 -> 2019-09-19; add optional golang completion
Date: Fri, 20 Sep 2019 20:14:49 +0000
Message-ID: <69163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69163
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Needed golang support for ycmd.

###### Things done
1. Fix ycmd build (see dfc7bdb)
2. Update ycmd to 2019-09-19 (see 7d21d6a)
3. Add golang completer support (see dee0cb7)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions : ubuntu-18.04
- [ n/a ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
    ```
    /nix/store/5xbbjfriyy7kmfkpwklls3418h9i7spx-ycmd-2019-09-19	 2122140720
    /nix/store/njw3hsp4pgm78nvx6m65avrvy416yma9-ycmd-2018-09-20	 1838635488
    ```
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69163
base-commit: 6dae6702c319daf10db12ff21eef1efbd8a080da
