From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rdkafka: 2015-11-03 -> 0.9.5
Date: Fri, 05 May 2017 02:57:48 +0000
Message-ID: <25519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25519
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The old package version did not have `pkgconfig` files, and it was making `haskellPackages.haskakafka` fail. With this change, it compiles successfully.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25519
base-commit: 7c283b44c989ffb75ee27f2d41b79933cca0b515
