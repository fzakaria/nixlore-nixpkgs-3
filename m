From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.3 -> 1.21.0
Date: Wed, 04 Jul 2018 12:17:11 +0000
Message-ID: <42986.c402461882@nixpkgs.nixlore.dev>
In-Reply-To: <42986@nixpkgs.nixlore.dev>
References: <42986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42986#issuecomment-402461882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42986&attempt_id=e1fefb1e-1242-4b38-95e3-acf2cda3e7b9)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/l816bx8lgm0jwb7hzbc105h0fv097zry-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/mi6h9xv7cc3a7w8f4sb4y3q298hs8kvy-libuv-1.21.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mi6h9xv7cc3a7w8f4sb4y3q298hs8kvy-libuv-1.21.0
shrinking /nix/store/mi6h9xv7cc3a7w8f4sb4y3q298hs8kvy-libuv-1.21.0/lib/libuv.so.1.0.0
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mi6h9xv7cc3a7w8f4sb4y3q298hs8kvy-libuv-1.21.0/lib
patching script interpreter paths in /nix/store/mi6h9xv7cc3a7w8f4sb4y3q298hs8kvy-libuv-1.21.0
checking for references to /build in /nix/store/mi6h9xv7cc3a7w8f4sb4y3q298hs8kvy-libuv-1.21.0...
/nix/store/mi6h9xv7cc3a7w8f4sb4y3q298hs8kvy-libuv-1.21.0
```
