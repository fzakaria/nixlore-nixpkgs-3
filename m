From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Wed, 04 Jul 2018 19:43:47 +0000
Message-ID: <43040.c402549089@nixpkgs.nixlore.dev>
In-Reply-To: <43040@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#issuecomment-402549089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43040&attempt_id=f4daab7b-23f7-4b92-b285-7b97dbc18a2e)

Attempted: libuv

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.security_tool

Partial log (click to expand)
```
 /nix/store/l816bx8lgm0jwb7hzbc105h0fv097zry-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/1vjis6fd0n2v6l03w6nc4lllqd1qwb6s-libuv-1.21.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1vjis6fd0n2v6l03w6nc4lllqd1qwb6s-libuv-1.21.0
shrinking /nix/store/1vjis6fd0n2v6l03w6nc4lllqd1qwb6s-libuv-1.21.0/lib/libuv.so.1.0.0
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vjis6fd0n2v6l03w6nc4lllqd1qwb6s-libuv-1.21.0/lib
patching script interpreter paths in /nix/store/1vjis6fd0n2v6l03w6nc4lllqd1qwb6s-libuv-1.21.0
checking for references to /build in /nix/store/1vjis6fd0n2v6l03w6nc4lllqd1qwb6s-libuv-1.21.0...
/nix/store/1vjis6fd0n2v6l03w6nc4lllqd1qwb6s-libuv-1.21.0
```
