From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 3.43 -> 3.430
Date: Wed, 14 Mar 2018 08:35:36 +0000
Message-ID: <36967.c372942979@nixpkgs.nixlore.dev>
In-Reply-To: <36967@nixpkgs.nixlore.dev>
References: <36967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36967#issuecomment-372942979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36967&attempt_id=6e4bc11a-8f59-43f4-b5c3-d4e49bd2c35c)

Attempted: cfitsio

Partial log (click to expand)
```
cp -a libcfitsio.so.5 /nix/store/nlysxv2yb8v91i8lj8zqflibgvzpccyp-cfitsio-3.430/lib
cp fitsio.h fitsio2.h longnam.h drvrsmem.h /nix/store/nlysxv2yb8v91i8lj8zqflibgvzpccyp-cfitsio-3.430/include
cp cfitsio.pc /nix/store/nlysxv2yb8v91i8lj8zqflibgvzpccyp-cfitsio-3.430/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nlysxv2yb8v91i8lj8zqflibgvzpccyp-cfitsio-3.430
shrinking /nix/store/nlysxv2yb8v91i8lj8zqflibgvzpccyp-cfitsio-3.430/lib/libcfitsio.so.5.3.43
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nlysxv2yb8v91i8lj8zqflibgvzpccyp-cfitsio-3.430/lib 
patching script interpreter paths in /nix/store/nlysxv2yb8v91i8lj8zqflibgvzpccyp-cfitsio-3.430
checking for references to /tmp/nix-build-cfitsio-3.430.drv-0 in /nix/store/nlysxv2yb8v91i8lj8zqflibgvzpccyp-cfitsio-3.430...
```
