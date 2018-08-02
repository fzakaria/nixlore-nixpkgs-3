From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: fix cross 'builds'
Date: Thu, 02 Aug 2018 19:14:26 +0000
Message-ID: <44349.c410037085@nixpkgs.nixlore.dev>
In-Reply-To: <44349@nixpkgs.nixlore.dev>
References: <44349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44349#issuecomment-410037085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44349&attempt_id=ee7a9dd8-8d69-4f1e-8b39-eaa51060b73d)

Attempted: pkgsCross.raspberryPi.raspberrypiWirelessFirmware

Partial log (click to expand)
```
unpacking source archive /nix/store/lqm5hnip4g4b05x6w248fcqxwbjlypcb-bluez-firmware_1.2-3+rpt5.debian.tar.xz
unpacking source archive /nix/store/pqcwn6nq03f2dixwbkmq9c528l4y0v09-firmware-brcm80211_20161130-3+rpt3_all.deb
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1525089442 of file ./debian/patches/series
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
/nix/store/g4mvw4y7v0467vmihjx5586g443f5mby-raspberrypi-wireless-firmware-2018-05-30-armv6l-unknown-linux-gnueabihf
```
