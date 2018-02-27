From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.19.1 -> 1.19.2
Date: Tue, 27 Feb 2018 06:16:49 +0000
Message-ID: <35811.c368759780@nixpkgs.nixlore.dev>
In-Reply-To: <35811@nixpkgs.nixlore.dev>
References: <35811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35811#issuecomment-368759780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35811&attempt_id=854f95b7-671e-4f0f-b4cb-b86e4b3414f5)

Partial log (click to expand)
```
 /nix/store/zwa643yj8xw3jfsv1x349qy7d2fbzdz3-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/zjkgnvj4cb2a82hsnw3hrigqwfswwirc-libuv-1.19.2/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zjkgnvj4cb2a82hsnw3hrigqwfswwirc-libuv-1.19.2
shrinking /nix/store/zjkgnvj4cb2a82hsnw3hrigqwfswwirc-libuv-1.19.2/lib/libuv.so.1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zjkgnvj4cb2a82hsnw3hrigqwfswwirc-libuv-1.19.2/lib
patching script interpreter paths in /nix/store/zjkgnvj4cb2a82hsnw3hrigqwfswwirc-libuv-1.19.2
checking for references to /build in /nix/store/zjkgnvj4cb2a82hsnw3hrigqwfswwirc-libuv-1.19.2...
/nix/store/zjkgnvj4cb2a82hsnw3hrigqwfswwirc-libuv-1.19.2
```
