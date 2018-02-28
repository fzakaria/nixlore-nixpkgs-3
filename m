From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapelib: 1.4.0 -> 1.4.1
Date: Wed, 28 Feb 2018 04:10:13 +0000
Message-ID: <36019.c369115491@nixpkgs.nixlore.dev>
In-Reply-To: <36019@nixpkgs.nixlore.dev>
References: <36019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36019#issuecomment-369115491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36019&attempt_id=ba761037-5867-4595-ae63-2682e067e67e)

Partial log (click to expand)
```
shrinking /nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1/bin/Shape_PointInPoly
shrinking /nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1/bin/shpcat
shrinking /nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1/bin/shptreedump
shrinking /nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1/bin/shpadd
shrinking /nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1/lib/libshp.so.2.0.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1/lib  /nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1/bin 
patching script interpreter paths in /nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1
checking for references to /tmp/nix-build-shapelib-1.4.1.drv-0 in /nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1...
/nix/store/dc39wljsqrwrdnz2c0072wsch1qdf03v-shapelib-1.4.1
```
