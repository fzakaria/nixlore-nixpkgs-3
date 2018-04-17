From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 0.0.20180304 -> 0.0.20180413
Date: Tue, 17 Apr 2018 13:55:36 +0000
Message-ID: <39035.c382001472@nixpkgs.nixlore.dev>
In-Reply-To: <39035@nixpkgs.nixlore.dev>
References: <39035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39035#issuecomment-382001472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39035&attempt_id=fbb3a20c-601b-4430-bff8-25f64cfd6fe0)

Attempted: linuxPackages_latest_xen_dom0.wireguard, linuxPackages_4_14.wireguard, linuxPackages.wireguard, linuxPackages_latest.wireguard, linuxPackages_hardened.wireguard, linuxPackages_4_15.wireguard, linuxPackages_xen_dom0_hardened.wireguard, linuxPackages_copperhead_hardened.wireguard, linuxPackages_4_16.wireguard, linuxPackages_latest_xen_dom0_hardened.wireguard, linuxPackages_latest_hardened.wireguard, linuxPackages_xen_dom0.wireguard, linuxPackages_4_9.wireguard, linuxPackages_testing_bcachefs.wireguard, wireguard, linuxPackages_4_4.wireguard

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages_samus_4_12.wireguard, linuxPackages_samus_latest.wireguard

Partial log (click to expand)
```
  CC [M]  drivers/input/keyboard/lkkbd.o
  AR      drivers/soc/renesas/built-in.o
  CC [M]  drivers/spi/spi-bcm2835.o
  CC      drivers/soc/fsl/guts.o
  CC [M]  drivers/mfd/da9063-i2c.o
  CC [M]  drivers/rtc/rtc-ac100.o
  CC [M]  drivers/staging/ccree/ssi_pm.o
building of '/nix/store/1z51sz204nn8y5nq9918mmkcypmzs9q6-linux-4.15.2018.04.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/22jpjibrx8vh57yvlazavzdmn5bv4y0q-wireguard-0.0.20180413.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/22jpjibrx8vh57yvlazavzdmn5bv4y0q-wireguard-0.0.20180413.drv', '/nix/store/hw083ilx4zws0kdc52fhcz3d88599j8q-wireguard-0.0.20180413.drv', '/nix/store/iglskjscampak81pamyi971gq5h9ni75-wireguard-0.0.20180413.drv', '/nix/store/k4k65d55k870gdqs5f4skvndx8mx8h1i-wireguard-0.0.20180413.drv', '/nix/store/mvrdz9ncjgylgy2pv78sm0fbb2m9gb7r-wireguard-0.0.20180413.drv', '/nix/store/vv5pl3bkqcwarpgqc0a0x6ac09wc1x01-wireguard-0.0.20180413.drv', '/nix/store/ydmjffm9z14c3fpc305gis72ij0qg6mh-wireguard-0.0.20180413.drv', '/nix/store/z2kbdg00jjr3xak2yncgmp4jvb5w8nc1-wireguard-0.0.20180413.drv' failed
```
