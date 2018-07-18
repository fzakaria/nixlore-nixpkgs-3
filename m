From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Wed, 18 Jul 2018 09:55:33 +0000
Message-ID: <43679.c405877529@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-405877529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43679&attempt_id=75cc7ee3-0b49-47f1-b505-45eb1bb2a891)

Attempted: ntl

Partial log (click to expand)
```
libtool: link: g++ -I../include -I. -g -O2 -pthread -o .libs/mat_lzz_pTest mat_lzz_pTest.cpp  ./.libs/libntl.so -L/nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1/lib -L/nix/store/5fmjd54c5g7a41b0f38r5i4qnjdl8ln6-gf2x-1.2/lib /nix/store/jvz2yldc7kcfxrfwi44dys82rf9qgwwl-gmp-6.1.2/lib/libgmp.so /nix/store/5fmjd54c5g7a41b0f38r5i4qnjdl8ln6-gf2x-1.2/lib/libgf2x.so /nix/store/i5znwsdi9yybfydd1kbdrsq5s4phjm93-gcc-7.3.0-lib/lib/../lib64/libstdc++.so -lm -pthread -Wl,-rpath -Wl,/nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1/lib -Wl,-rpath -Wl,/nix/store/jvz2yldc7kcfxrfwi44dys82rf9qgwwl-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/5fmjd54c5g7a41b0f38r5i4qnjdl8ln6-gf2x-1.2/lib -Wl,-rpath -Wl,/nix/store/i5znwsdi9yybfydd1kbdrsq5s4phjm93-gcc-7.3.0-lib/lib/../lib64
make[1]: Leaving directory '/build/ntl-11.2.1/src'
running mat_lzz_pTest

seed=772080562
testing multiplication....................................................................................................
testing inversion....................................................................................................
testing solve.....................................................[singular]...............................................
building of '/nix/store/4yqnn871nv88lyfk2349q1b8fv9m917v-ntl-11.2.1.drv' timed out after 3600 seconds
error: build of '/nix/store/4yqnn871nv88lyfk2349q1b8fv9m917v-ntl-11.2.1.drv' failed
```
