From: "ekureina" <ekureina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] solarus: init at 1.4.5
Date: Wed, 06 Jul 2016 01:46:55 +0000
Message-ID: <16743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16743
X-GitHub-Login: ekureina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Expanding the distribution scope of the Solarus game engine to NixOS and Nix.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Obviously, the engine does need games, but I didn't know if I needed to create a separate pull request for the existing games I've packaged, or if I could add them here, so I've left them off.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16743
base-commit: 6d16ececdd4c59437c7a6db7ab1cb030e24d627e
