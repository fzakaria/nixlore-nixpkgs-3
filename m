From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 3.41 -> 3.43
Date: Mon, 05 Mar 2018 00:23:10 +0000
Message-ID: <36316.c370278584@nixpkgs.nixlore.dev>
In-Reply-To: <36316@nixpkgs.nixlore.dev>
References: <36316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36316#issuecomment-370278584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36316&attempt_id=5bf95147-4997-4a86-a0b9-c63f6f9df421)

Partial log (click to expand)
```
cp fitsio.h fitsio2.h longnam.h drvrsmem.h /nix/store/6q00ardpyjk0kycxpm9k6dhdyqxjmdxc-cfitsio-3.43/include
cp cfitsio.pc /nix/store/6q00ardpyjk0kycxpm9k6dhdyqxjmdxc-cfitsio-3.43/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6q00ardpyjk0kycxpm9k6dhdyqxjmdxc-cfitsio-3.43
shrinking /nix/store/6q00ardpyjk0kycxpm9k6dhdyqxjmdxc-cfitsio-3.43/lib/libcfitsio.so.5.3.43
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6q00ardpyjk0kycxpm9k6dhdyqxjmdxc-cfitsio-3.43/lib
patching script interpreter paths in /nix/store/6q00ardpyjk0kycxpm9k6dhdyqxjmdxc-cfitsio-3.43
checking for references to /build in /nix/store/6q00ardpyjk0kycxpm9k6dhdyqxjmdxc-cfitsio-3.43...
/nix/store/6q00ardpyjk0kycxpm9k6dhdyqxjmdxc-cfitsio-3.43
```
