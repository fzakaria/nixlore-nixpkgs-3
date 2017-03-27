From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] OCaml Package Updates
Date: Mon, 27 Mar 2017 21:44:10 +0000
Message-ID: <24393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24393
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Keep our OCaml ecosystem up to date
* Pave the way for release of [BAP](https://github.com/BinaryAnalysisPlatform/bap) on NixOS (this brings all its dependencies up to date for my [branch](https://github.com/maurer/nixpkgs/tree/bap) which will introduce it)

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is a batch update of OCaml packages. If you want I can split it up, but most of it is fairly straightforward version bumps/bugfixes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24393
base-commit: af33b23de3144b2c2085dda19dc223369683a495
