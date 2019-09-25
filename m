From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plantuml-syntax: add vim plugin
Date: Wed, 25 Sep 2019 14:02:12 +0000
Message-ID: <69418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69418
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add https://github.com/aklt/plantuml-syntax to vim-plugins

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>

###### Motivation for this change
Wanted plantuml syntax highlighting in Vim

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
    ```bash
    - system: `"x86_64-darwin"`
    - host os: `Darwin 16.7.0, macOS 10.12.6`
    - multi-user?: `no`
    - sandbox: `no`
    - version: `nix-env (Nix) 2.3`
    - channels(siriobalmelli): `"nixpkgs"`
    - nixpkgs: `/Users/siriobalmelli/.nix-defexpr/channels/nixpkgs`
    ```
   - [x] other Linux distributions
    ```bash
     - system: `"x86_64-linux"`
     - host os: `Linux 4.15.0-45-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
     - multi-user?: `no`
     - sandbox: `yes`
     - version: `nix-env (Nix) 2.3`
     - channels(admlocal): `"nixpkgs, sirio.tar.gz"`
     - nixpkgs: `/home/admlocal/.nix-defexpr/channels/nixpkgs`
    ```
- [ n/a ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ n/a ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ n/a ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69418
base-commit: 4f31c024d1e40b8e19badc832c8a99ce19143a5b
