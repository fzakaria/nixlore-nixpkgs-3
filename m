From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.1 -> 0.16.2
Date: Tue, 21 Aug 2018 17:29:34 +0000
Message-ID: <45279.c414756295@nixpkgs.nixlore.dev>
In-Reply-To: <45279@nixpkgs.nixlore.dev>
References: <45279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45279#issuecomment-414756295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45279&attempt_id=d15eae2b-5e71-4780-a9fe-dd91689dde29)

Attempted: particl-core, particl-qt

Partial log (click to expand)
```
 /nix/store/rm5hs2mg6rw6p1j2fsaiyx4jnspr3qxs-coreutils-8.29/bin/mkdir -p '/nix/store/fp4vsxyb8hngdp9gfkvc9vrxkr14sd96-particl-core-0.16.2.0/lib/pkgconfig'
 /nix/store/rm5hs2mg6rw6p1j2fsaiyx4jnspr3qxs-coreutils-8.29/bin/install -c -m 644 libparticlconsensus.pc '/nix/store/fp4vsxyb8hngdp9gfkvc9vrxkr14sd96-particl-core-0.16.2.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.2.0.drv-0/particl-core-0.16.2.0'
make[1]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.2.0.drv-0/particl-core-0.16.2.0'
post-installation fixup
gzipping man pages under /nix/store/fp4vsxyb8hngdp9gfkvc9vrxkr14sd96-particl-core-0.16.2.0/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/fp4vsxyb8hngdp9gfkvc9vrxkr14sd96-particl-core-0.16.2.0/lib  /nix/store/fp4vsxyb8hngdp9gfkvc9vrxkr14sd96-particl-core-0.16.2.0/bin
patching script interpreter paths in /nix/store/fp4vsxyb8hngdp9gfkvc9vrxkr14sd96-particl-core-0.16.2.0
error: build of '/nix/store/73n50qlawnkz9pv7jjwxxrblnb2agp0y-particl-qt-0.16.2.0.drv' failed
```
