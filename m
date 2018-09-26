From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paxctl: Fix darwin and cross and use for linux cross
Date: Wed, 26 Sep 2018 17:38:52 +0000
Message-ID: <47395.c424805660@nixpkgs.nixlore.dev>
In-Reply-To: <47395@nixpkgs.nixlore.dev>
References: <47395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47395#issuecomment-424805660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47395&attempt_id=29ac8883-b07f-4654-b67a-df10e1263220)

Attempted: paxctl

Partial log (click to expand)
```
/nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/bash ../../gcc-7.3.0/gcc/../move-if-change tmp-check.h tree-check.h
echo timestamp > s-check
cp doc/gcc.1 doc/g++.1
/build/build/./prev-gcc/xg++ -B/build/build/./prev-gcc/ -B/nix/store/hsll9qb86yp1i5x2gq3rd0aq2by39hdj-gcc-7.3.0/aarch64-unknown-linux-gnu/bin/ -nostdinc++ -B/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/src/.libs -B/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/libsupc++/.libs  -I/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/include/aarch64-unknown-linux-gnu  -I/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/include  -I/build/gcc-7.3.0/libstdc++-v3/libsupc++ -L/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/src/.libs -L/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/libsupc++/.libs   -O2 -I/nix/store/sfn26s5v25ij5dpm25wai61kzn1qib3d-glibc-2.27-dev/include -B/nix/store/g97b0yrifmx5jyv22m4jlahcjplk54pa-glibc-2.27/lib/ -idirafter /nix/store/sfn26s5v25ij5dpm25wai61kzn1qib3d-glibc-2.27-dev/include -idirafter /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/lib/gcc/aarch64-linux-gnu/5.4.0/include-fixed -Wl,-rpath,/nix/store/9lc772hfk46x9y9m774qkawpayfbhdg2-gcc-7.3.0-lib/lib -Wl,-L/nix/store/g97b0yrifmx5jyv22m4jlahcjplk54pa-glibc-2.27/lib -Wl,-rpath -Wl,/nix/store/g97b0yrifmx5jyv22m4jlahcjplk54pa-glibc-2.27/lib -Wl,-L/nix/store/g97b0yrifmx5jyv22m4jlahcjplk54pa-glibc-2.27/lib -gtoggle -DIN_GCC     -fno-exceptions -fno-rtti -fasynchronous-unwind-tables -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wmissing-format-attribute -Woverloaded-virtual -pedantic -Wno-long-long -Wno-variadic-macros -Wno-overlength-strings   -DHAVE_CONFIG_H -DGENERATOR_FILE -fno-PIE -static-libstdc++ -static-libgcc -O2 -I/nix/store/sfn26s5v25ij5dpm25wai61kzn1qib3d-glibc-2.27-dev/include -B/nix/store/g97b0yrifmx5jyv22m4jlahcjplk54pa-glibc-2.27/lib/ -idirafter /nix/store/sfn26s5v25ij5dpm25wai61kzn1qib3d-glibc-2.27-dev/include -idirafter /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/lib/gcc/aarch64-linux-gnu/5.4.0/include-fixed -Wl,-rpath,/nix/store/9lc772hfk46x9y9m774qkawpayfbhdg2-gcc-7.3.0-lib/lib -Wl,-L/nix/store/g97b0yrifmx5jyv22m4jlahcjplk54pa-glibc-2.27/lib -Wl,-rpath -Wl,/nix/store/g97b0yrifmx5jyv22m4jlahcjplk54pa-glibc-2.27/lib -Wl,-L/nix/store/g97b0yrifmx5jyv22m4jlahcjplk54pa-glibc-2.27/lib -no-pie -o build/gengtype \
    build/gengtype.o build/errors.o build/gengtype-lex.o build/gengtype-parse.o build/gengtype-state.o build/version.o .././libiberty/libiberty.a
building of '/nix/store/9nrr2v4x39578fl2yv7mciw82g1v58mj-gcc-7.3.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/gvxv53an678d0s7kl68y123d50z7inkl-bootstrap-stage4-gcc-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w2fj2rzavxkvpzcxb8d9k4k9qiwslmz1-bootstrap-stage4-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b800p6hyr6iz0blcbpg9zr8042zz2npf-paxctl-0.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b800p6hyr6iz0blcbpg9zr8042zz2npf-paxctl-0.9.drv' failed
```
