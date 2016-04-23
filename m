From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emby: init at 3.0.5930
Date: Sat, 23 Apr 2016 14:30:36 +0000
Message-ID: <14925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14925
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR contains a new package for emby as well as a basic emby service (based on plex service)

This package and service has been running for some hours on multiple hosts and all basic functionality is working fine.
###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14925
base-commit: a1b39b9990f2c23f31875a5993441ea686885df3
