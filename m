From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro: add higan-sfc core
Date: Sun, 04 Mar 2018 05:32:57 +0000
Message-ID: <36238.c370203496@nixpkgs.nixlore.dev>
In-Reply-To: <36238@nixpkgs.nixlore.dev>
References: <36238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36238#issuecomment-370203496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36238&attempt_id=2e51bf39-655b-4fd2-9050-f417e0633b86)

Partial log (click to expand)
```
                                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~^
g++ -o out/higan_sfc_libretro.so obj/libretro_sfc.o obj/libco.o obj/emulator.o obj/audio.o obj/video.o obj/resource.o obj/sfc-interface.o obj/sfc-system.o obj/sfc-controller.o obj/sfc-cartridge.o obj/sfc-memory.o obj/sfc-cpu.o obj/sfc-smp.o obj/sfc-dsp.o obj/sfc-ppu.o obj/sfc-expansion.o obj/sfc-satellaview.o obj/sfc-21fx.o obj/sfc-icd2.o obj/sfc-mcc.o obj/sfc-nss.o obj/sfc-event.o obj/sfc-sa1.o obj/sfc-superfx.o obj/sfc-armdsp.o obj/sfc-hitachidsp.o obj/sfc-necdsp.o obj/sfc-epsonrtc.o obj/sfc-sharprtc.o obj/sfc-spc7110.o obj/sfc-sdd1.o obj/sfc-obc1.o obj/sfc-msu1.o obj/sfc-bsmemory.o obj/sfc-sufamiturbo.o obj/gb-interface.o obj/gb-system.o obj/gb-memory.o obj/gb-cartridge.o obj/gb-cpu.o obj/gb-ppu.o obj/gb-apu.o obj/processor-arm7tdmi.o obj/processor-gsu.o obj/processor-hg51b.o obj/processor-lr35902.o obj/processor-spc700.o obj/processor-upd96050.o obj/processor-wdc65816.o -ldl -fopenmp -shared
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9cvrmmrr78jxkv0ki9cj4lhvlr82l0k1-libretro-higan-sfc-2017-06-04
shrinking /nix/store/9cvrmmrr78jxkv0ki9cj4lhvlr82l0k1-libretro-higan-sfc-2017-06-04/lib/retroarch/cores/higan_sfc_libretro.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cvrmmrr78jxkv0ki9cj4lhvlr82l0k1-libretro-higan-sfc-2017-06-04/lib  /nix/store/9cvrmmrr78jxkv0ki9cj4lhvlr82l0k1-libretro-higan-sfc-2017-06-04/bin 
patching script interpreter paths in /nix/store/9cvrmmrr78jxkv0ki9cj4lhvlr82l0k1-libretro-higan-sfc-2017-06-04
checking for references to /tmp/nix-build-libretro-higan-sfc-2017-06-04.drv-0 in /nix/store/9cvrmmrr78jxkv0ki9cj4lhvlr82l0k1-libretro-higan-sfc-2017-06-04...
```
