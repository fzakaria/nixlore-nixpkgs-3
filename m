From: "ne0phyte" <ne0phyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] avr-gcc-libc: binutils 2.25->2.26,gcc 4.8.4->5.3.0,avr-libc 1.8.1->2.0
Date: Thu, 31 Mar 2016 01:16:21 +0000
Message-ID: <14330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14330
X-GitHub-Login: ne0phyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Updated the packages fetched by avr-gcc-libc to support more recent Atmel MCUs.
I wasn't sure if this should go into a separate nix package (because of the gcc 4.x -> 5.x change).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14330
base-commit: 57f4678bbb266496edf122602fe7815ccf77b0d6
