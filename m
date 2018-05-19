From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 22:52:23 +0000
Message-ID: <40744.c390437822@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#issuecomment-390437822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40744&attempt_id=3970d78e-2bda-4432-bc87-abbea78fe906)

Attempted: linuxPackages_testing_bcachefs.wireguard, linuxPackages_4_16.wireguard, linuxPackages_4_14.wireguard, linuxPackages.wireguard, linuxPackages_hardened.wireguard, linuxPackages_4_9.wireguard, linuxPackages_copperhead_stable.wireguard, linuxPackages_latest_hardened.wireguard, linuxPackages_4_4.wireguard, linuxPackages_copperhead_lts.wireguard, wireguard-tools, linuxPackages_xen_dom0_hardened.wireguard, linuxPackages_latest_xen_dom0.wireguard, linuxPackages_xen_dom0.wireguard, linuxPackages_latest.wireguard, linuxPackages_latest_xen_dom0_hardened.wireguard

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages_samus_4_12.wireguard, linuxPackages_samus_latest.wireguard

Partial log (click to expand)
```
  CC      drivers/usb/serial/digi_acceleport.mod.o
  CC      drivers/usb/serial/empeg.mod.o
  CC      drivers/usb/serial/f81232.mod.o
  CC      drivers/usb/serial/f81534.mod.o
  CC      drivers/usb/serial/ftdi_sio.mod.o
  CC      drivers/usb/serial/garmin_gps.mod.o
  CC      drivers/usb/serial/io_edgeport.mod.o
building of '/nix/store/5c7v8ky956f316l3p0s1masc2vaibhx0-linux-4.14.41-a.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dngc6n98slj7vx7z188q16f4jijkz5qb-wireguard-0.0.20180514.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/71ggkkj7g4hfh2bimwfmldnc5wf2slfn-wireguard-0.0.20180514.drv', '/nix/store/7mvxi97acr769b4cz92cdx0cfp8a7b30-wireguard-0.0.20180514.drv', '/nix/store/c52h7nr96wl8jk9brzdhzkqy8am0fk54-wireguard-0.0.20180514.drv', '/nix/store/d937r30cy59nr266m2vrw370n082i02w-wireguard-0.0.20180514.drv', '/nix/store/dngc6n98slj7vx7z188q16f4jijkz5qb-wireguard-0.0.20180514.drv', '/nix/store/rn06sanwgp4h6j963c79s74k4s28kh8b-wireguard-0.0.20180514.drv', '/nix/store/xnazpf0nlwqkxhhxg2aafd4v88m67bgp-wireguard-0.0.20180514.drv', '/nix/store/yfcc8i504hn46qqwi9m7da6yhrhcp1a3-wireguard-0.0.20180514.drv' failed
```
