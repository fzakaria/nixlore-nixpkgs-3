From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plex, plexpass: update to 0.9.15.6.1714
Date: Sun, 28 Feb 2016 22:32:09 +0000
Message-ID: <13558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13558
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): ~~NixOS / OSX~~ / **Linux**
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This is unusual for plex and plexpass to be on the same revision. I feel it's appropriate to leave both sources in there, since we would just redo it as soon as plexpass gets a newer version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13558
base-commit: 57f7ff00fe468f07fe72ffa8189ab5a4a5fa5ea1
