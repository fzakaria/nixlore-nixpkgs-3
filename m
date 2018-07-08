From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: 1.1 -> 1.2
Date: Sun, 08 Jul 2018 21:26:18 +0000
Message-ID: <43230.c403318441@nixpkgs.nixlore.dev>
In-Reply-To: <43230@nixpkgs.nixlore.dev>
References: <43230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43230#issuecomment-403318441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43230&attempt_id=d0cddaf9-03ec-4c60-b350-f63553f7b3d9)

Attempted: gf2x

Partial log (click to expand)
```
make[2]: Leaving directory '/build/gf2x-1.2/tests'
make[1]: Leaving directory '/build/gf2x-1.2/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/43jwgghxgkx55v01l81zj5fbxq8syxgg-gf2x-1.2
shrinking /nix/store/43jwgghxgkx55v01l81zj5fbxq8syxgg-gf2x-1.2/lib/libgf2x.so.1.0.2
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/43jwgghxgkx55v01l81zj5fbxq8syxgg-gf2x-1.2/lib
patching script interpreter paths in /nix/store/43jwgghxgkx55v01l81zj5fbxq8syxgg-gf2x-1.2
checking for references to /build in /nix/store/43jwgghxgkx55v01l81zj5fbxq8syxgg-gf2x-1.2...
/nix/store/43jwgghxgkx55v01l81zj5fbxq8syxgg-gf2x-1.2
```
