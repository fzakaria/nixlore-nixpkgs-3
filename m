From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vis: 2016-07-15 -> 2016-08-24
Date: Sat, 17 Sep 2016 04:25:09 +0000
Message-ID: <18686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18686
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. update.
2. removed superfluous dependency on unzip.
3. moved pkgconfig to nativeBuildInputs.
4. renamed vis-nightly -> vis-unstable following new naming guidelines.
5. fixed VIS_PATH with _$HOME/.config_ to allow personal configurations and highlighters following upstream's usage of the variable.
6. added a desktop shortcut.
7. added myself to maintainers.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18686
base-commit: 83e611fcd1c81e2dc6b9b47818a2b24e58b47151
