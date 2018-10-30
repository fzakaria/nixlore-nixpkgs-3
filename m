From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 30 Oct 2018 20:06:10 +0000
Message-ID: <48286.c434449933@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-434449933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=9ce6c62c-9689-43e6-ab73-f15df53a988d)

Attempted: axoloti, dfu-programmer, gcc, newlib, qmk_firmware, teensy-loader-cli

Partial log (click to expand)
```
 ^~~~~~~~
/nix/store/lxi68avn1z2ihd4xxma4wl7y5ws19sg3-libc++-5.0.2/include/c++/v1/cmath:589:1: error: template with C linkage
 template <class _A1>
 ^~~~~~~~
/nix/store/lxi68avn1z2ihd4xxma4wl7y5ws19sg3-libc++-5.0.2/include/c++/v1/cmath:601:1: error: template with C linkage
 template <class _A1>
 ^~~~~~~~
make: *** [/private/tmp/nix-build-axoloti-1.0.12-2.drv-0/source/platform_linux/../chibios/os/ports/GCC/ARMCMx/rules.mk:163: build/obj/units.o] Error 1
builder for '/nix/store/nwmnccq9dpdgy6qdw6l5j85124zl131p-axoloti-1.0.12-2.drv' failed with exit code 1
error: build of '/nix/store/nwmnccq9dpdgy6qdw6l5j85124zl131p-axoloti-1.0.12-2.drv', '/nix/store/wy6nxg0j9lhq64b8ad6nsaz8a1llml63-qmk_firmware-0.6.144.drv' failed
```
