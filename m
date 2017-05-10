From: "Admasnd" <Admasnd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Android Studio Version Bump 2.2.3 -> 2.3.1
Date: Wed, 10 May 2017 22:04:13 +0000
Message-ID: <25689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25689
X-GitHub-Login: Admasnd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current version of Android Studio in Nixpkgs (2.2.3) has an error that prevents running developed 
apps on an Android phone. The latest version (2.3.1) fixes this issue.
###### Things done
Updated version number, build number, and sha256 hash. Warning: In order to get the lastest sha256 hash, I used the build error output. I could not find where the official sha256 hashes are published for Android Studio.
- [ ] Tested using sandboxing (http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`"0cw483xxpc3alg5gv5gqfr2ri98pvdb5kzpmbn5jk04gcwhhylin"nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux"0cw483xxpc3alg5gv5gqfr2ri98pvdb5kzpmbn5jk04gcwhhylin"
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25689
base-commit: 42bf19cc04da8c8ba917ec865d9780a75fff9a8a
