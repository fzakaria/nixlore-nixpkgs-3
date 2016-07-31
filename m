From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] geogebra: init at 5.0.264.0
Date: Sun, 31 Jul 2016 12:40:44 +0000
Message-ID: <17400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17400
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Geogebra package was not included in the repo.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is my first nix package so you should definitely look over it.
# Licensing

I'm not sure whether [the Geogebra License](https://www.geogebra.org/license/) qualifies as a free license. The code is GPL but the assets to not allow commercial use. You may want to look at this more closely.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17400
base-commit: d6452987fb1af2aece6367c9d8d98ce1993ecc79
