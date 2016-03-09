From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 44.0.2 -> 45.0
Date: Wed, 09 Mar 2016 00:21:27 +0000
Message-ID: <13773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13773
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): 
  - [X] NixOS
  - [ ] OSX
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More
- Various security fixes
- Tab Groups (Panorama) feature removed
- Instant browser tab sharing through Hello
- Tabs synced via Firefox Accounts from other devices are now shown in dropdown area of Awesome Bar when searching
- Synced Tabs button in button bar
- Guarani [gn] locale added

https://www.mozilla.org/en-US/firefox/45.0/releasenotes/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13773
base-commit: d92bb56f74f216f90d111e79afa39ef6e7888900
