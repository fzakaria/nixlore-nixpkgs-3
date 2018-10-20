From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Sat, 20 Oct 2018 22:30:44 +0000
Message-ID: <48286.c431623002@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-431623002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=de01e4c4-5a5b-41c6-abae-d11596e2e201)

Attempted: avrdudess, dfu-programmer, gcc, newlib, opentx, qmk_firmware, stdenv

Partial log (click to expand)
```
[ 37%] Linking CXX executable ../../firmware.elf
/nix/store/z6pvjan22wqxcg787kyw89jl64dhh2ks-arm-none-eabi-binutils-2.30/bin/arm-none-eabi-ld: cannot find -lstdc++_nano
/nix/store/z6pvjan22wqxcg787kyw89jl64dhh2ks-arm-none-eabi-binutils-2.30/bin/arm-none-eabi-ld: cannot find -lg_nano
/nix/store/z6pvjan22wqxcg787kyw89jl64dhh2ks-arm-none-eabi-binutils-2.30/bin/arm-none-eabi-ld: cannot find -lc_nano
collect2: error: ld returned 1 exit status
make[2]: *** [radio/src/CMakeFiles/firmware.dir/build.make:2581: firmware.elf] Error 1
make[1]: *** [CMakeFiles/Makefile2:148: radio/src/CMakeFiles/firmware.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/2rj8qpc4diy91cx0w2zn1dbwx8la3kqv-opentx-2.2.1.drv' failed with exit code 2
error: build of '/nix/store/2rj8qpc4diy91cx0w2zn1dbwx8la3kqv-opentx-2.2.1.drv', '/nix/store/mqmr0syag2p7ch8lddnnph5sjvhml8wc-qmk_firmware-0.6.144.drv' failed
```
