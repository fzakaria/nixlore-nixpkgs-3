From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pycharm: 2017.1 -> 2017.1.2 -> 2017.1.3 [release 17.03]
Date: Mon, 22 May 2017 17:26:19 +0000
Message-ID: <25996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25996
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the same as https://github.com/NixOS/nixpkgs/pull/25673, but done against the `release-17.03` branch instead of `master`, as things were moved around on `master` (`idea` was renamed to `jetbrains`)

Please merge, as otherwise `pycharm-professional` isn't available for 17.03 (version 2017.1 tarball was removed by vendor).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25996
base-commit: 4d07c0346261b59588f256e8e55a7a8bef584052
