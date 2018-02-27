From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: 4.2.0 -> 4.3.0a
Date: Tue, 27 Feb 2018 06:11:25 +0000
Message-ID: <35807.c368758908@nixpkgs.nixlore.dev>
In-Reply-To: <35807@nixpkgs.nixlore.dev>
References: <35807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35807#issuecomment-368758908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35807&attempt_id=ef79dd72-aced-42cf-93b8-b44668806610)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libspatialite-4.3.0a'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5h2i5qs22wmhsp3ymhf3hs793w8z884f-libspatialite-4.3.0a
shrinking /nix/store/5h2i5qs22wmhsp3ymhf3hs793w8z884f-libspatialite-4.3.0a/lib/mod_spatialite.so.7.1.0
shrinking /nix/store/5h2i5qs22wmhsp3ymhf3hs793w8z884f-libspatialite-4.3.0a/lib/libspatialite.so.7.1.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5h2i5qs22wmhsp3ymhf3hs793w8z884f-libspatialite-4.3.0a/lib
patching script interpreter paths in /nix/store/5h2i5qs22wmhsp3ymhf3hs793w8z884f-libspatialite-4.3.0a
checking for references to /build in /nix/store/5h2i5qs22wmhsp3ymhf3hs793w8z884f-libspatialite-4.3.0a...
/nix/store/5h2i5qs22wmhsp3ymhf3hs793w8z884f-libspatialite-4.3.0a
```
