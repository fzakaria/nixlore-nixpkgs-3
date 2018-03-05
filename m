From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 3.41 -> 3.43
Date: Mon, 05 Mar 2018 02:35:58 +0000
Message-ID: <36316.c370293525@nixpkgs.nixlore.dev>
In-Reply-To: <36316@nixpkgs.nixlore.dev>
References: <36316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36316#issuecomment-370293525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36316&attempt_id=d1a7abdb-0c21-4543-b065-553951de39f1)

Partial log (click to expand)
```
cp fitsio.h fitsio2.h longnam.h drvrsmem.h /nix/store/p02lpr2jb4vxnypdx4m5956h9pb0pg2s-cfitsio-3.43/include
cp cfitsio.pc /nix/store/p02lpr2jb4vxnypdx4m5956h9pb0pg2s-cfitsio-3.43/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p02lpr2jb4vxnypdx4m5956h9pb0pg2s-cfitsio-3.43
shrinking /nix/store/p02lpr2jb4vxnypdx4m5956h9pb0pg2s-cfitsio-3.43/lib/libcfitsio.so.5.3.43
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p02lpr2jb4vxnypdx4m5956h9pb0pg2s-cfitsio-3.43/lib 
patching script interpreter paths in /nix/store/p02lpr2jb4vxnypdx4m5956h9pb0pg2s-cfitsio-3.43
checking for references to /tmp/nix-build-cfitsio-3.43.drv-0 in /nix/store/p02lpr2jb4vxnypdx4m5956h9pb0pg2s-cfitsio-3.43...
/nix/store/p02lpr2jb4vxnypdx4m5956h9pb0pg2s-cfitsio-3.43
```
