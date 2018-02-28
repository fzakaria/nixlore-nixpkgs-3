From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi: 2017-07-18 -> 2018-02-17
Date: Wed, 28 Feb 2018 19:36:23 +0000
Message-ID: <36128.c369357002@nixpkgs.nixlore.dev>
In-Reply-To: <36128@nixpkgs.nixlore.dev>
References: <36128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36128#issuecomment-369357002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36128&attempt_id=db2cfb56-ce50-4e32-9c47-0a82a0a8b2cd)

Partial log (click to expand)
```
  CC [M]  sound/hda/hdac_regmap.o
  LD [M]  sound/i2c/other/snd-ak4114.o
  CC      ipc/msg.o
  CC      drivers/clocksource/rockchip_timer.o
  LD [M]  sound/i2c/other/snd-ak4113.o
  CC [M]  drivers/fmc/fmc-dump.o
building of '/nix/store/6axm1ansasm04bbadgjbdxa1dd0fbbq3-linux-4.15.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/1aprpkahsjhraj9fgap5syywz033gw1p-rtlwifi_new-2018-02-17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y9fw5j0wg3dfjb1v7l5m3i4n6pmgv7ky-rtlwifi_new-2018-02-17.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1aprpkahsjhraj9fgap5syywz033gw1p-rtlwifi_new-2018-02-17.drv', '/nix/store/8rpm4sxzfp1sxashwr3c67a19fb61vd4-rtlwifi_new-2018-02-17.drv', '/nix/store/y9fw5j0wg3dfjb1v7l5m3i4n6pmgv7ky-rtlwifi_new-2018-02-17.drv' failed
```
