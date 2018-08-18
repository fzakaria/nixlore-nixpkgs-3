From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 11.2.1 -> 11.3.0
Date: Sat, 18 Aug 2018 13:10:33 +0000
Message-ID: <45301.c414056910@nixpkgs.nixlore.dev>
In-Reply-To: <45301@nixpkgs.nixlore.dev>
References: <45301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45301#issuecomment-414056910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45301&attempt_id=35db4fc6-f53e-4abf-a5a3-d1fed876f075)

Attempted: ntl

Partial log (click to expand)
```

---------------------------------
making lzz_pEXGCDTest
make[1]: Entering directory '/build/ntl-11.3.0/src'
./libtool-build/libtool --tag=CXX --mode=link g++ -I../include -I.  -g -O2 -pthread  -o lzz_pEXGCDTest lzz_pEXGCDTest.cpp libntl.la #LSHAR
libtool: link: g++ -I../include -I. -g -O2 -pthread -o .libs/lzz_pEXGCDTest lzz_pEXGCDTest.cpp  ./.libs/libntl.so -L/nix/store/d1wzwijr513rj20wwz2279k1x4y4amvy-ntl-11.3.0/lib -L/nix/store/dwy361jcqkw4syyzyrqbfgwhjs16yvda-gf2x-1.2/lib /nix/store/kpvpna9wlm63draafwvx1f7mfck7xri1-gmp-6.1.2/lib/libgmp.so /nix/store/dwy361jcqkw4syyzyrqbfgwhjs16yvda-gf2x-1.2/lib/libgf2x.so /nix/store/hz4wr6xc8nxr64p8q6rzrzajaaa9v54p-gcc-7.3.0-lib/lib/../lib64/libstdc++.so -lm -pthread -Wl,-rpath -Wl,/nix/store/d1wzwijr513rj20wwz2279k1x4y4amvy-ntl-11.3.0/lib -Wl,-rpath -Wl,/nix/store/kpvpna9wlm63draafwvx1f7mfck7xri1-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/dwy361jcqkw4syyzyrqbfgwhjs16yvda-gf2x-1.2/lib -Wl,-rpath -Wl,/nix/store/hz4wr6xc8nxr64p8q6rzrzajaaa9v54p-gcc-7.3.0-lib/lib/../lib64
make[1]: Leaving directory '/build/ntl-11.3.0/src'
running lzz_pEXGCDTest
building of '/nix/store/y7xph0mz8ap4cy68hlcfbksf62qlwswi-ntl-11.3.0.drv' timed out after 3600 seconds
error: build of '/nix/store/y7xph0mz8ap4cy68hlcfbksf62qlwswi-ntl-11.3.0.drv' failed
```
