From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 30 Oct 2018 21:02:20 +0000
Message-ID: <48286.c434468336@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-434468336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=ebedf6db-533e-4951-bf21-d6d13efac025)

Attempted: axoloti, dfu-programmer, gcc, newlib, qmk_firmware, teensy-loader-cli

Partial log (click to expand)
```
/build/build/./gcc/xgcc -B/build/build/./gcc/   -msp8 -O2  -DIN_GCC  -DCROSS_DIRECTORY_STRUCTURE  -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -DDF=SF -Dinhibit_libc -mcall-prologues -Os -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector -Dinhibit_libc  -DDF=SF -Dinhibit_libc -mcall-prologues -Os -I. -I. -I../../.././gcc -I../../../../gcc-7.3.0/libgcc -I../../../../gcc-7.3.0/libgcc/. -I../../../../gcc-7.3.0/libgcc/../gcc -I../../../../gcc-7.3.0/libgcc/../include  -DHAVE_CC_TLS -DUSE_EMUTLS -o _satfractTIHQ.o -MT _satfractTIHQ.o -MD -MP -MF _satfractTIHQ.dep -DL_satfract -DFROM_TI -DTO_HQ -c ../../../../gcc-7.3.0/libgcc/fixed-bit.c -fvisibility=hidden -DHIDE_EXPORTS
building of '/nix/store/2c8dkbrx2zdi1gk1cb0wj3jh0jdpz6ms-avr-stage-static-gcc-debug-7.3.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wn03qv0zi813pcx0ppdzrfxlflcql3ff-avr-stage-static-gcc-debug-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qkpr63xyy1gs8hnw0s4znql5sjkcbwcy-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jdd9bl0bg18nd0mvk0gn6mf59m4ch0a3-avr-libc-2.0.0-avr.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1ca1397x6v5icikbis3ls9fihh9klrg0-avr-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/54m1674ybfgvjgi7z4b6cdpm93lh3c3n-avr-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fvhbpf0z7igcls0ca16n19pk0grhl8ad-avr-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/n0jxmmxhdxzdbr8sxilmkrki5pb9yjbn-qmk_firmware-0.6.144.drv': 2 dependencies couldn't be built
error: build of '/nix/store/bp1lnx8mwhbn1gs6dzp2vl3y5qw8psbb-axoloti-1.0.12-2.drv', '/nix/store/n0jxmmxhdxzdbr8sxilmkrki5pb9yjbn-qmk_firmware-0.6.144.drv' failed
```
