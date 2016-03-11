From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plex: plexpass: 0.9.15.6.1714 -> 0.9.16.0.1754
Date: Fri, 11 Mar 2016 02:03:42 +0000
Message-ID: <13829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13829
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS) **no**
- [x] Built on platform(s): NixOS / OSX / Linux **NixOS (aka Linux)**
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` **n/a**
- [x] Tested execution of all binary files (usually in `./result/bin/`) **yes**
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md). **yes**
###### More

(It already uses HTTPS as well)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13829
base-commit: cc53e62644db04ed4536e8bd1b54af1b2ead4d0f
