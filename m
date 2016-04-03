From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager: 1.0.6 -> 1.0.12
Date: Sun, 03 Apr 2016 10:53:04 +0000
Message-ID: <14421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14421
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Also pulls in networkmanager-applet at 1.0.10 as it is no longer in sync with the NM version.

So this is tested on NixOS (where it works just fine), but I haven't been able to interact with it using plasma-nm as the KDE rebuild is taking FOREVER on the hardware I have available for testing. `nmtui` works though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14421
base-commit: b8755a4cdf8dd426ac642c006825d302dfe5f4b1
