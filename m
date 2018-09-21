From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame: 2017-03-02 -> 2018-09-13
Date: Fri, 21 Sep 2018 17:27:18 +0000
Message-ID: <47137.c423613161@nixpkgs.nixlore.dev>
In-Reply-To: <47137@nixpkgs.nixlore.dev>
References: <47137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47137#issuecomment-423613161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47137&attempt_id=b3f97cb9-07c8-4fd3-9455-8024f9e97503)

Attempted: libretro.mame

Partial log (click to expand)
```
Compiling src/mame/drivers/mpu4mod2sw.cpp...
g++    -MMD -MP -MP -D__LIBRETRO__ -DPTR64=1 -DCRLF=2 -DLSB_FIRST -DFLAC__NO_DLL -DPUGIXML_HEADER_ONLY -DNATIVE_DRC=drcbe_x64 -DLUA_COMPAT_ALL -DLUA_COMPAT_5_1 -DLUA_COMPAT_5_2 -I"../../../../../src/osd" -I"../../../../../src/emu" -I"../../../../../src/devices" -I"../../../../../src/mame" -I"../../../../../src/lib" -I"../../../../../src/lib/util" -I"../../../../../src/lib/netlist" -I"../../../../../3rdparty" -I"../../../../generated/mame/layout" -I"../../../../../3rdparty/libflac/include" -I"../../../../../3rdparty/glm" -I"../../../../../3rdparty/libjpeg"   -O2 -m64 -fPIC -pipe -O3 -fno-strict-aliasing -Wno-unknown-pragmas -Wall -Wcast-align -Wundef -Wformat-security -Wwrite-strings -Wno-sign-compare -Wno-conversion -Wno-error=deprecated-declarations -Wno-unused-result -Wno-array-bounds -m64 -x c++ -std=c++14 -Woverloaded-virtual -Wsuggest-override -flifetime-dse=1 -include ../../../../libretro/obj/x64/libretro/emu.h -include /build/mame-9f9e6b6/src/osd/libretro/retroprefix.h -o "../../../../libretro/obj/x64/libretro/src/mame/drivers/mpu4mod2sw.o" -c "../../../../../src/mame/drivers/mpu4mod2sw.cpp"
Compiling src/mame/drivers/mpu4mod4yam.cpp...
g++    -MMD -MP -MP -D__LIBRETRO__ -DPTR64=1 -DCRLF=2 -DLSB_FIRST -DFLAC__NO_DLL -DPUGIXML_HEADER_ONLY -DNATIVE_DRC=drcbe_x64 -DLUA_COMPAT_ALL -DLUA_COMPAT_5_1 -DLUA_COMPAT_5_2 -I"../../../../../src/osd" -I"../../../../../src/emu" -I"../../../../../src/devices" -I"../../../../../src/mame" -I"../../../../../src/lib" -I"../../../../../src/lib/util" -I"../../../../../src/lib/netlist" -I"../../../../../3rdparty" -I"../../../../generated/mame/layout" -I"../../../../../3rdparty/libflac/include" -I"../../../../../3rdparty/glm" -I"../../../../../3rdparty/libjpeg"   -O2 -m64 -fPIC -pipe -O3 -fno-strict-aliasing -Wno-unknown-pragmas -Wall -Wcast-align -Wundef -Wformat-security -Wwrite-strings -Wno-sign-compare -Wno-conversion -Wno-error=deprecated-declarations -Wno-unused-result -Wno-array-bounds -m64 -x c++ -std=c++14 -Woverloaded-virtual -Wsuggest-override -flifetime-dse=1 -include ../../../../libretro/obj/x64/libretro/emu.h -include /build/mame-9f9e6b6/src/osd/libretro/retroprefix.h -o "../../../../libretro/obj/x64/libretro/src/mame/drivers/mpu4mod4yam.o" -c "../../../../../src/mame/drivers/mpu4mod4yam.cpp"
Compiling src/mame/drivers/mpu4plasma.cpp...
g++    -MMD -MP -MP -D__LIBRETRO__ -DPTR64=1 -DCRLF=2 -DLSB_FIRST -DFLAC__NO_DLL -DPUGIXML_HEADER_ONLY -DNATIVE_DRC=drcbe_x64 -DLUA_COMPAT_ALL -DLUA_COMPAT_5_1 -DLUA_COMPAT_5_2 -I"../../../../../src/osd" -I"../../../../../src/emu" -I"../../../../../src/devices" -I"../../../../../src/mame" -I"../../../../../src/lib" -I"../../../../../src/lib/util" -I"../../../../../src/lib/netlist" -I"../../../../../3rdparty" -I"../../../../generated/mame/layout" -I"../../../../../3rdparty/libflac/include" -I"../../../../../3rdparty/glm" -I"../../../../../3rdparty/libjpeg"   -O2 -m64 -fPIC -pipe -O3 -fno-strict-aliasing -Wno-unknown-pragmas -Wall -Wcast-align -Wundef -Wformat-security -Wwrite-strings -Wno-sign-compare -Wno-conversion -Wno-error=deprecated-declarations -Wno-unused-result -Wno-array-bounds -m64 -x c++ -std=c++14 -Woverloaded-virtual -Wsuggest-override -flifetime-dse=1 -include ../../../../libretro/obj/x64/libretro/emu.h -include /build/mame-9f9e6b6/src/osd/libretro/retroprefix.h -o "../../../../libretro/obj/x64/libretro/src/mame/drivers/mpu4plasma.o" -c "../../../../../src/mame/drivers/mpu4plasma.cpp"
Compiling src/mame/drivers/mpu4sw.cpp...
g++    -MMD -MP -MP -D__LIBRETRO__ -DPTR64=1 -DCRLF=2 -DLSB_FIRST -DFLAC__NO_DLL -DPUGIXML_HEADER_ONLY -DNATIVE_DRC=drcbe_x64 -DLUA_COMPAT_ALL -DLUA_COMPAT_5_1 -DLUA_COMPAT_5_2 -I"../../../../../src/osd" -I"../../../../../src/emu" -I"../../../../../src/devices" -I"../../../../../src/mame" -I"../../../../../src/lib" -I"../../../../../src/lib/util" -I"../../../../../src/lib/netlist" -I"../../../../../3rdparty" -I"../../../../generated/mame/layout" -I"../../../../../3rdparty/libflac/include" -I"../../../../../3rdparty/glm" -I"../../../../../3rdparty/libjpeg"   -O2 -m64 -fPIC -pipe -O3 -fno-strict-aliasing -Wno-unknown-pragmas -Wall -Wcast-align -Wundef -Wformat-security -Wwrite-strings -Wno-sign-compare -Wno-conversion -Wno-error=deprecated-declarations -Wno-unused-result -Wno-array-bounds -m64 -x c++ -std=c++14 -Woverloaded-virtual -Wsuggest-override -flifetime-dse=1 -include ../../../../libretro/obj/x64/libretro/emu.h -include /build/mame-9f9e6b6/src/osd/libretro/retroprefix.h -o "../../../../libretro/obj/x64/libretro/src/mame/drivers/mpu4sw.o" -c "../../../../../src/mame/drivers/mpu4sw.cpp"
building of '/nix/store/hb7yqv6xm214dbksbxg3nb5plf7w6gkf-libretro-mame-2017-06-04.drv' timed out after 3600 seconds
error: build of '/nix/store/hb7yqv6xm214dbksbxg3nb5plf7w6gkf-libretro-mame-2017-06-04.drv' failed
```
