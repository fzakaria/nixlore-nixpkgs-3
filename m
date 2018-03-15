From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: Change hash for 3.43 to reflect upstream
Date: Thu, 15 Mar 2018 03:50:57 +0000
Message-ID: <36959.c373252357@nixpkgs.nixlore.dev>
In-Reply-To: <36959@nixpkgs.nixlore.dev>
References: <36959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36959#issuecomment-373252357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36959&attempt_id=a1f9f77b-ef0c-4e3c-9393-3e519842b1cf)

Attempted: cfitsio

Partial log (click to expand)
```
cp fitsio.h fitsio2.h longnam.h drvrsmem.h /nix/store/45xcf1cdz41nsbl4mfs3l0jmc2m92pd0-cfitsio-3.43/include
cp cfitsio.pc /nix/store/45xcf1cdz41nsbl4mfs3l0jmc2m92pd0-cfitsio-3.43/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/45xcf1cdz41nsbl4mfs3l0jmc2m92pd0-cfitsio-3.43
shrinking /nix/store/45xcf1cdz41nsbl4mfs3l0jmc2m92pd0-cfitsio-3.43/lib/libcfitsio.so.5.3.43
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/45xcf1cdz41nsbl4mfs3l0jmc2m92pd0-cfitsio-3.43/lib
patching script interpreter paths in /nix/store/45xcf1cdz41nsbl4mfs3l0jmc2m92pd0-cfitsio-3.43
checking for references to /build in /nix/store/45xcf1cdz41nsbl4mfs3l0jmc2m92pd0-cfitsio-3.43...
/nix/store/45xcf1cdz41nsbl4mfs3l0jmc2m92pd0-cfitsio-3.43
```
