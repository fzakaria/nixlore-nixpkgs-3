From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: 4.1.1p1 -> 4.1.1p2
Date: Sat, 21 Jul 2018 16:22:39 +0000
Message-ID: <43853.c406807610@nixpkgs.nixlore.dev>
In-Reply-To: <43853@nixpkgs.nixlore.dev>
References: <43853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43853#issuecomment-406807610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43853&attempt_id=d2a2b8b4-d566-475d-b14e-dc100028ee88)

Attempted: singular

Partial log (click to expand)
```
making ZZ_pEXTest
make[1]: Entering directory '/build/ntl-11.2.1/src'
./libtool-build/libtool --tag=CXX --mode=link g++ -I../include -I.  -g -O2 -pthread  -o ZZ_pEXTest ZZ_pEXTest.cpp libntl.la #LSHAR
libtool: link: g++ -I../include -I. -g -O2 -pthread -o .libs/ZZ_pEXTest ZZ_pEXTest.cpp  ./.libs/libntl.so -L/nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1/lib -L/nix/store/5fmjd54c5g7a41b0f38r5i4qnjdl8ln6-gf2x-1.2/lib /nix/store/jvz2yldc7kcfxrfwi44dys82rf9qgwwl-gmp-6.1.2/lib/libgmp.so /nix/store/5fmjd54c5g7a41b0f38r5i4qnjdl8ln6-gf2x-1.2/lib/libgf2x.so /nix/store/i5znwsdi9yybfydd1kbdrsq5s4phjm93-gcc-7.3.0-lib/lib/../lib64/libstdc++.so -lm -pthread -Wl,-rpath -Wl,/nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1/lib -Wl,-rpath -Wl,/nix/store/jvz2yldc7kcfxrfwi44dys82rf9qgwwl-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/5fmjd54c5g7a41b0f38r5i4qnjdl8ln6-gf2x-1.2/lib -Wl,-rpath -Wl,/nix/store/i5znwsdi9yybfydd1kbdrsq5s4phjm93-gcc-7.3.0-lib/lib/../lib64
make[1]: Leaving directory '/build/ntl-11.2.1/src'
running ZZ_pEXTest
building of '/nix/store/4yqnn871nv88lyfk2349q1b8fv9m917v-ntl-11.2.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hhc8h2a1cb4k0vpvgn664lsmyv0gk3pw-flint-2.5.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h8a9nffam1fkfjb875z16wisv00r03py-singular-4.1.1p2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/h8a9nffam1fkfjb875z16wisv00r03py-singular-4.1.1p2.drv' failed
```
