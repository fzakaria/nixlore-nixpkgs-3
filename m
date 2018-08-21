From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spdlib: init at 3.3.0
Date: Tue, 21 Aug 2018 21:32:26 +0000
Message-ID: <45446.c414828755@nixpkgs.nixlore.dev>
In-Reply-To: <45446@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446#issuecomment-414828755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45446&attempt_id=3124b0be-05a7-4ae9-ba6b-48ae46b48dad)

Attempted: LAStools, spdlib

Partial log (click to expand)
```
        ^
/nix/store/l9xdymzmwjwgam5b4866a3r1fyy878hk-gdal-2.3.1/include/cpl_port.h:997:74: note: expanded from macro 'CPL_WARN_DEPRECATED'
    #define CPL_WARN_DEPRECATED(x)                       __attribute__ ((deprecated(x)))
                                                                         ^
2 warnings and 1 error generated.
make[2]: *** [src/CMakeFiles/spdio.dir/build.make:63: src/CMakeFiles/spdio.dir/spd/SPDDataExporter.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1640: src/CMakeFiles/spdio.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/diahbi3yrjq9wv62dva44wrgq0kzjhpv-spdlib-3.3.0.drv' failed with exit code 2
error: build of '/nix/store/diahbi3yrjq9wv62dva44wrgq0kzjhpv-spdlib-3.3.0.drv' failed
```
