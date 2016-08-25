From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Springrts and springlobby update
Date: Thu, 25 Aug 2016 01:43:51 +0000
Message-ID: <17979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17979
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I updated springLobby with a patch that reverses https://github.com/springlobby/springlobby/commit/58b423e62dbd7fa2d33d73aa382b01d520133baa. Now there's some bug that requires the lobby to be closed and then opened again for it to properly detect spring.

maintainers @phreedom @qknight @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17979
base-commit: afb821fa154f113bfdf3f96d7451a37ebbac61eb
