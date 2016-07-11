From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wine: 1.9.13 -> 1.9.14
Date: Mon, 11 Jul 2016 15:39:23 +0000
Message-ID: <16862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16862
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update wine and wineStaging for latest releases.
Basic wine functionality was tested.
Only 32bit version was built and tested
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- Update wineUnstable: 1.9.13 -> 1.9.14
- Update staging: 1.9.13 -> 1.9.14
- Add myself as co-maintainer, because I am do regular updates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16862
base-commit: 6a3e2f89fb9f3c206cceef94926806a4a09a16db
