From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Thu, 22 Mar 2018 22:05:50 +0000
Message-ID: <37662.c375473015@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375473015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37662&attempt_id=5a726bea-dedb-4f48-acf8-bcc0095f07e0)

Attempted: libdvdread

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 src/dvdread/bitreader.h src/dvdread/dvd_reader.h src/dvdread/dvd_udf.h src/dvdread/ifo_print.h src/dvdread/ifo_read.h src/dvdread/ifo_types.h src/dvdread/nav_print.h src/dvdread/nav_read.h src/dvdread/nav_types.h src/dvdread/version.h '/nix/store/dr0ps08716fhniggawzg9f9s7d74r8v7-libdvdread-6.0.0/include/dvdread'
make[1]: Leaving directory '/build/libdvdread-6.0.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dr0ps08716fhniggawzg9f9s7d74r8v7-libdvdread-6.0.0
shrinking /nix/store/dr0ps08716fhniggawzg9f9s7d74r8v7-libdvdread-6.0.0/lib/libdvdread.so.4.2.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dr0ps08716fhniggawzg9f9s7d74r8v7-libdvdread-6.0.0/lib
patching script interpreter paths in /nix/store/dr0ps08716fhniggawzg9f9s7d74r8v7-libdvdread-6.0.0
checking for references to /build in /nix/store/dr0ps08716fhniggawzg9f9s7d74r8v7-libdvdread-6.0.0...
/nix/store/dr0ps08716fhniggawzg9f9s7d74r8v7-libdvdread-6.0.0
```
