From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyncall: install cmake modules, man pages, use upstream's preferred URL
Date: Wed, 16 May 2018 21:22:49 +0000
Message-ID: <40615.c389670150@nixpkgs.nixlore.dev>
In-Reply-To: <40615@nixpkgs.nixlore.dev>
References: <40615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40615#issuecomment-389670150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40615&attempt_id=3057fc7b-f909-4629-804c-be89fb87d8c0)

Attempted: dyncall

Partial log (click to expand)
```
cp /build/dyncall-1.0/./dynload/dynload.h  /nix/store/876j6af8jm8bms8vjz8rf71rh6x2x2y0-dyncall-1.0/include
make[1]: Leaving directory '/build/dyncall-1.0/dynload'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/876j6af8jm8bms8vjz8rf71rh6x2x2y0-dyncall-1.0
gzipping man pages under /nix/store/876j6af8jm8bms8vjz8rf71rh6x2x2y0-dyncall-1.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/876j6af8jm8bms8vjz8rf71rh6x2x2y0-dyncall-1.0/lib
patching script interpreter paths in /nix/store/876j6af8jm8bms8vjz8rf71rh6x2x2y0-dyncall-1.0
checking for references to /build in /nix/store/876j6af8jm8bms8vjz8rf71rh6x2x2y0-dyncall-1.0...
/nix/store/876j6af8jm8bms8vjz8rf71rh6x2x2y0-dyncall-1.0
```
