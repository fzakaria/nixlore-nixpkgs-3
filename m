From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialindex: 1.8.1 -> 1.8.5
Date: Tue, 27 Feb 2018 06:08:43 +0000
Message-ID: <35806.c368758504@nixpkgs.nixlore.dev>
In-Reply-To: <35806@nixpkgs.nixlore.dev>
References: <35806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35806#issuecomment-368758504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35806&attempt_id=12d408b2-215d-408e-99aa-8e395932b7ed)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/spatialindex-src-1.8.5/include'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v04z2rdi3q942zr0n1f35q7zv9lm0gmy-libspatialindex-1.8.5
shrinking /nix/store/v04z2rdi3q942zr0n1f35q7zv9lm0gmy-libspatialindex-1.8.5/lib/libspatialindex_c.so.4.0.1
shrinking /nix/store/v04z2rdi3q942zr0n1f35q7zv9lm0gmy-libspatialindex-1.8.5/lib/libspatialindex.so.4.0.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v04z2rdi3q942zr0n1f35q7zv9lm0gmy-libspatialindex-1.8.5/lib
patching script interpreter paths in /nix/store/v04z2rdi3q942zr0n1f35q7zv9lm0gmy-libspatialindex-1.8.5
checking for references to /build in /nix/store/v04z2rdi3q942zr0n1f35q7zv9lm0gmy-libspatialindex-1.8.5...
/nix/store/v04z2rdi3q942zr0n1f35q7zv9lm0gmy-libspatialindex-1.8.5
```
