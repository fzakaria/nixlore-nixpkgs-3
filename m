From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pytonPackages.libvirt: 1.3.2 -> 1.3.3
Date: Tue, 19 Apr 2016 22:05:34 +0000
Message-ID: <14836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14836
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

libvirt was already updated to 1.3.3, but pythonPackages.libvirt wasn't. The second one asserts that the versions match, so it won't build atm.
I added a comment to libvirt to remember bumping the python package aswell.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14836
base-commit: e758611191a7c1ca1a77f3fdd52e54f03c0594cf
