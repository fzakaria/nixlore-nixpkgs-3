From: "Adjective-Object" <Adjective-Object@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xdo: from 0.3 -> 0.5
Date: Sun, 06 Mar 2016 05:13:52 +0000
Message-ID: <13704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13704
X-GitHub-Login: Adjective-Object
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Tests done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS / OSX / Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Changes made
1. Updated xdo to the most recent major release.
   This incorporates a number of bugfixes, as well as adding the
   `below` and `above` actions.
2. Moved source fetching from `fetchurl` to `fetchFromGitHub`.

cc @meisternu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13704
base-commit: 12379f63f9d4e840bcab057fd96a05e9e0404aa3
