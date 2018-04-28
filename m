From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netcat-openbsd-1.187-1-1.190-1 - set version from 1.187 to 1.190:
Date: Sat, 28 Apr 2018 08:03:42 +0000
Message-ID: <39642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39642
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://metadata.ftp-master.debian.org/changelogs/main/n/netcat-openbsd/netcat-openbsd_1.190-1_changelog

https://github.com/NixOS/nixpkgs/pull/39605

###### Motivation for this change
[ookhoi@p70:~]$ sudo nixos-rebuild switch --upgrade
[..]
error: cannot download netcat-openbsd_1.187-1.debian.tar.xz from any mirror
builder for '/nix/store/y7a0fcyv9bg87n0m87xxl398f273y7kh-netcat-openbsd_1.187-1.debian.tar.xz.drv' failed with exit code 1
[..]
cannot build derivation '/nix/store/yyzqrrh9mks0m73n6h89b1s5fpb8k61d-netcat-openbsd-1.187.drv': 1 dependencies couldn't be built
[..]
cannot build derivation '/nix/store/cg4l25bwb131bvjj5jbm58g0g7ji83zb-system-path.drv': 1 dependencies couldn't be built
[..]
cannot build derivation '/nix/store/6mw49gzyqadqdhhxkprnfm5mc2ka0dv3-nixos-system-p70-18.09pre138515.ab5dcdddd18.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6mw49gzyqadqdhhxkprnfm5mc2ka0dv3-nixos-system-p70-18.09pre138515.ab5dcdddd18.drv' failed

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39642
base-commit: 9ece83c251abc66b75b9861d38ba13681c48f97e
