From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Fri, 23 Mar 2018 16:52:52 +0000
Message-ID: <37662.c375730748@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375730748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37662&attempt_id=243628d6-1697-49e6-8e41-5b3f48e717dc)

Attempted: libdvdread

The following builds were skipped because they don't evaluate on x86_64-darwin: libdvdnav

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 AUTHORS ChangeLog COPYING NEWS README TODO '/nix/store/g5mjwnb88srbl2b7zw0l7hbc1zmljcn9-libdvdread-6.0.0/share/doc/libdvdread'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/g5mjwnb88srbl2b7zw0l7hbc1zmljcn9-libdvdread-6.0.0/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 misc/dvdread.pc '/nix/store/g5mjwnb88srbl2b7zw0l7hbc1zmljcn9-libdvdread-6.0.0/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/g5mjwnb88srbl2b7zw0l7hbc1zmljcn9-libdvdread-6.0.0/include/dvdread'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 src/dvdread/bitreader.h src/dvdread/dvd_reader.h src/dvdread/dvd_udf.h src/dvdread/ifo_print.h src/dvdread/ifo_read.h src/dvdread/ifo_types.h src/dvdread/nav_print.h src/dvdread/nav_read.h src/dvdread/nav_types.h src/dvdread/version.h '/nix/store/g5mjwnb88srbl2b7zw0l7hbc1zmljcn9-libdvdread-6.0.0/include/dvdread'
make[1]: Leaving directory '/private/tmp/nix-build-libdvdread-6.0.0.drv-0/libdvdread-6.0.0'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5mjwnb88srbl2b7zw0l7hbc1zmljcn9-libdvdread-6.0.0/lib
patching script interpreter paths in /nix/store/g5mjwnb88srbl2b7zw0l7hbc1zmljcn9-libdvdread-6.0.0
```
