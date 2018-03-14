From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 3.43 -> 3.430
Date: Wed, 14 Mar 2018 08:40:15 +0000
Message-ID: <36967.c372944091@nixpkgs.nixlore.dev>
In-Reply-To: <36967@nixpkgs.nixlore.dev>
References: <36967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36967#issuecomment-372944091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36967&attempt_id=a404c277-bcf4-4591-998e-a2477af7bf7f)

Attempted: cfitsio

Partial log (click to expand)
```
cp fitsio.h fitsio2.h longnam.h drvrsmem.h /nix/store/2pkxa0m59ss8j7k85pdcf35lqvmnrdkq-cfitsio-3.430/include
cp cfitsio.pc /nix/store/2pkxa0m59ss8j7k85pdcf35lqvmnrdkq-cfitsio-3.430/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2pkxa0m59ss8j7k85pdcf35lqvmnrdkq-cfitsio-3.430
shrinking /nix/store/2pkxa0m59ss8j7k85pdcf35lqvmnrdkq-cfitsio-3.430/lib/libcfitsio.so.5.3.43
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2pkxa0m59ss8j7k85pdcf35lqvmnrdkq-cfitsio-3.430/lib
patching script interpreter paths in /nix/store/2pkxa0m59ss8j7k85pdcf35lqvmnrdkq-cfitsio-3.430
checking for references to /build in /nix/store/2pkxa0m59ss8j7k85pdcf35lqvmnrdkq-cfitsio-3.430...
/nix/store/2pkxa0m59ss8j7k85pdcf35lqvmnrdkq-cfitsio-3.430
```
