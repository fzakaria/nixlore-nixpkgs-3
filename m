From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_4_18: HID: core: fix grouping by application
Date: Tue, 04 Sep 2018 23:40:58 +0000
Message-ID: <46061.c418552119@nixpkgs.nixlore.dev>
In-Reply-To: <46061@nixpkgs.nixlore.dev>
References: <46061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46061#issuecomment-418552119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46061&attempt_id=790e1f0e-63a8-48fc-8461-f20b99ec0a2e)

Attempted: linux_4_18

Partial log (click to expand)
```
  CC      drivers/cpuidle/sysfs.o
  CC      drivers/cpuidle/poll_state.o
  AR      drivers/cpuidle/built-in.a
  CC [M]  drivers/crypto/cavium/nitrox/nitrox_main.o
  CC [M]  drivers/crypto/cavium/nitrox/nitrox_isr.o
  CC [M]  drivers/crypto/cavium/nitrox/nitrox_lib.o
  CC [M]  drivers/crypto/cavium/nitrox/nitrox_hal.o
  CC [M]  drivers/crypto/cavium/nitrox/nitrox_reqmgr.o
building of '/nix/store/07jpgxrj0dv5d5pvndnzbvpj8mrz7j1x-linux-4.18.5.drv' timed out after 3600 seconds
error: build of '/nix/store/07jpgxrj0dv5d5pvndnzbvpj8mrz7j1x-linux-4.18.5.drv' failed
```
