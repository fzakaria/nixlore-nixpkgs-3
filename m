From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 8.1.0 -> 8.2.0
Date: Thu, 09 Aug 2018 03:35:53 +0000
Message-ID: <44799.c411626158@nixpkgs.nixlore.dev>
In-Reply-To: <44799@nixpkgs.nixlore.dev>
References: <44799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44799#issuecomment-411626158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44799&attempt_id=bc04c532-8683-4689-b826-be3d5044916e)

Attempted: avrgcc

Partial log (click to expand)
```
mv -f _tablejump2.visT _tablejump2.vis
/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/xgcc -B/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/ -B/nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/bin/ -B/nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/lib/ -isystem /nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/include -isystem /nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/sys-include    -g -O2 -mmcu=avrxmega2 -O2  -g -O2 -DIN_GCC  -DCROSS_DIRECTORY_STRUCTURE  -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -DDF=SF -Dinhibit_libc -mcall-prologues -Os -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector -Dinhibit_libc  -DDF=SF -Dinhibit_libc -mcall-prologues -Os -I. -I. -I../../.././gcc -I../../../../libgcc -I../../../../libgcc/. -I../../../../libgcc/../gcc -I../../../../libgcc/../include  -DHAVE_CC_TLS -DUSE_EMUTLS -o _tablejump2.o -MT _tablejump2.o -MD -MP -MF _tablejump2.dep -DL_tablejump2 -xassembler-with-cpp -c ../../../../libgcc/config/avr/lib1funcs.S -include _tablejump2.vis
/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/xgcc -B/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/ -B/nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/bin/ -B/nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/lib/ -isystem /nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/include -isystem /nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/sys-include    -g -O2 -mmcu=avrxmega2 -O2  -g -O2 -DIN_GCC  -DCROSS_DIRECTORY_STRUCTURE  -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -DDF=SF -Dinhibit_libc -mcall-prologues -Os -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector -Dinhibit_libc  -DDF=SF -Dinhibit_libc -mcall-prologues -Os -I. -I. -I../../.././gcc -I../../../../libgcc -I../../../../libgcc/. -I../../../../libgcc/../gcc -I../../../../libgcc/../include  -DHAVE_CC_TLS -DUSE_EMUTLS -o _copy_data_s.o -MT _copy_data_s.o -MD -MP -MF _copy_data_s.dep -DSHARED -DL_copy_data -xassembler-with-cpp -c ../../../../libgcc/config/avr/lib1funcs.S
/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/nm -pg _copy_data_s.o | gawk 'NF == 3 && $2 !~ /^[UN]$/ && $3 !~ /.*_compat/ && $3 !~ /.*@.*/ { print "\t.hidden", $3 }' > _copy_data.visT
mv -f _copy_data.visT _copy_data.vis
/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/xgcc -B/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/ -B/nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/bin/ -B/nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/lib/ -isystem /nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/include -isystem /nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/sys-include    -g -O2 -mmcu=avrxmega2 -O2  -g -O2 -DIN_GCC  -DCROSS_DIRECTORY_STRUCTURE  -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -DDF=SF -Dinhibit_libc -mcall-prologues -Os -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector -Dinhibit_libc  -DDF=SF -Dinhibit_libc -mcall-prologues -Os -I. -I. -I../../.././gcc -I../../../../libgcc -I../../../../libgcc/. -I../../../../libgcc/../gcc -I../../../../libgcc/../include  -DHAVE_CC_TLS -DUSE_EMUTLS -o _copy_data.o -MT _copy_data.o -MD -MP -MF _copy_data.dep -DL_copy_data -xassembler-with-cpp -c ../../../../libgcc/config/avr/lib1funcs.S -include _copy_data.vis
/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/xgcc -B/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/ -B/nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/bin/ -B/nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/lib/ -isystem /nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/include -isystem /nix/store/60nsw4xqhwkmldlnw8wp0hrky5cx20ff-avr-gcc-8.2.0/avr/sys-include    -g -O2 -mmcu=avrxmega2 -O2  -g -O2 -DIN_GCC  -DCROSS_DIRECTORY_STRUCTURE  -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -DDF=SF -Dinhibit_libc -mcall-prologues -Os -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector -Dinhibit_libc  -DDF=SF -Dinhibit_libc -mcall-prologues -Os -I. -I. -I../../.././gcc -I../../../../libgcc -I../../../../libgcc/. -I../../../../libgcc/../gcc -I../../../../libgcc/../include  -DHAVE_CC_TLS -DUSE_EMUTLS -o _clear_bss_s.o -MT _clear_bss_s.o -MD -MP -MF _clear_bss_s.dep -DSHARED -DL_clear_bss -xassembler-with-cpp -c ../../../../libgcc/config/avr/lib1funcs.S
/private/tmp/nix-build-avr-gcc-8.2.0.drv-0/gcc-8.2.0/gcc-build/./gcc/nm -pg _clear_bss_s.o | gawk 'NF == 3 && $2 !~ /^[UN]$/ && $3 !~ /.*_compat/ && $3 !~ /.*@.*/ { print "\t.hidden", $3 }' > _clear_bss.visT
building of '/nix/store/piy53s0zawq5y0lcx7iyk5nvmgiqwgmv-avr-gcc-8.2.0.drv' timed out after 1800 seconds
error: build of '/nix/store/piy53s0zawq5y0lcx7iyk5nvmgiqwgmv-avr-gcc-8.2.0.drv' failed
```
