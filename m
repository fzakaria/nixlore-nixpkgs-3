From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtorrentRasterbar: 1.0.6 -> 1.0.9
Date: Sun, 03 Apr 2016 22:52:52 +0000
Message-ID: <14431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14431
X-GitHub-Login: nico202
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
###### More

Fixes issue https://bbs.archlinux.org/viewtopic.php?id=206627 present in nixos deluge right now

cc @Phreedom

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14431
base-commit: 9f1576313d3b847ace2fc4d028a0e63e2e15875e
