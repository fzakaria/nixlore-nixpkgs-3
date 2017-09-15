From: "alicebob" <alicebob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add buildGo19Package and use as default
Date: Fri, 15 Sep 2017 08:10:43 +0000
Message-ID: <29411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29411
X-GitHub-Login: alicebob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

buildGoPackage still uses Go 1.8, while Go 1.9 is the new default.

Go 1.9 was introduced in https://github.com/NixOS/nixpkgs/commit/3189b016470f68ccae2b76d0a15a5ccd4c60b523 by @cstrahan

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29411
base-commit: d0090c0941109482045f3a95ad55c15d72068394
