From: "kosta" <kosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Build zopfli on macos
Date: Wed, 29 Nov 2017 16:33:02 +0000
Message-ID: <32176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32176
X-GitHub-Login: kosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build zopfli on macos

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)

Tested on debian

- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions

Tested on macOS and Debian. Installing a NixOS as we speak :)

- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

Works on debian (not testable on macos: freezes my mac...)

- [x] Tested execution of all binary files (usually in `./result/bin/`)

Yes!

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32176
base-commit: 2dfbc5f8ed5b2ad6e6d46e66af15d89a2cb8a7df
