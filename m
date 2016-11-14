From: "dyrnade" <dyrnade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] d binding for gtk
Date: Mon, 14 Nov 2016 12:42:45 +0000
Message-ID: <20411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20411
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
D bindings for gtk. I couldnt build it yet because of above errors.

building path(s) ‘/nix/store/1f0345wiy7f0cgz3yrjsgy9f136iag6f-gtkd’
unpacking sources
unpacking source archive /nix/store/qgj3a219dijmgjc6jd74780xxhj57l57-GtkD-v3.3.1-src
source root is GtkD-v3.3.1-src
patching sources
configuring
no configure script, doing nothing
building
ldconfig -O -m64 -Isrc -c src/atk/HyperlinkImplIF.d -ofsrc/atk/HyperlinkImplIF.o
ldconfig: invalid option -- 'O'
Try `ldconfig --help' or `ldconfig --usage' for more information.
make: *** [GNUmakefile:210: src/atk/HyperlinkImplIF.o] Error 64


###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20411
base-commit: ce7a438156e8a11e7a0188c163112723264476ac
