From: "proglodyte" <proglodyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] v8: 4.5.107 -> 5.4.232
Date: Sat, 23 Jul 2016 23:08:54 +0000
Message-ID: <17220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17220
X-GitHub-Login: proglodyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrade to latest v8
###### Things done
- [ ] Tested using sandboxing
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

Upgraded to latest v8. Updated v8 version and deps, also created a new
patch similar to what existed for v4.5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17220
base-commit: a18abd2aa34c44d089790f381be9061aa4b3c48a
