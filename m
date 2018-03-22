From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Thu, 22 Mar 2018 22:06:18 +0000
Message-ID: <37662.c375473127@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375473127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37662&attempt_id=fb2c5d45-d0e4-4b50-afcc-2f18303110e6)

Attempted: libdvdread

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 src/dvdread/bitreader.h src/dvdread/dvd_reader.h src/dvdread/dvd_udf.h src/dvdread/ifo_print.h src/dvdread/ifo_read.h src/dvdread/ifo_types.h src/dvdread/nav_print.h src/dvdread/nav_read.h src/dvdread/nav_types.h src/dvdread/version.h '/nix/store/lz4n1lydyi9x35xmknxma8zh6n8m22lx-libdvdread-6.0.0/include/dvdread'
make[1]: Leaving directory '/build/libdvdread-6.0.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lz4n1lydyi9x35xmknxma8zh6n8m22lx-libdvdread-6.0.0
shrinking /nix/store/lz4n1lydyi9x35xmknxma8zh6n8m22lx-libdvdread-6.0.0/lib/libdvdread.so.4.2.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lz4n1lydyi9x35xmknxma8zh6n8m22lx-libdvdread-6.0.0/lib
patching script interpreter paths in /nix/store/lz4n1lydyi9x35xmknxma8zh6n8m22lx-libdvdread-6.0.0
checking for references to /build in /nix/store/lz4n1lydyi9x35xmknxma8zh6n8m22lx-libdvdread-6.0.0...
/nix/store/lz4n1lydyi9x35xmknxma8zh6n8m22lx-libdvdread-6.0.0
```
