From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Fri, 23 Mar 2018 16:52:53 +0000
Message-ID: <37662.c375730762@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375730762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37662&attempt_id=0a30829d-44e1-4e22-8835-dde9557bcf36)

Attempted: libdvdnav, libdvdread

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libdvdnav-6.0.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hdiwc1pali7x1d22lrd6la33slm4150j-libdvdnav-6.0.0
shrinking /nix/store/hdiwc1pali7x1d22lrd6la33slm4150j-libdvdnav-6.0.0/lib/libdvdnav.so.4.2.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hdiwc1pali7x1d22lrd6la33slm4150j-libdvdnav-6.0.0/lib
patching script interpreter paths in /nix/store/hdiwc1pali7x1d22lrd6la33slm4150j-libdvdnav-6.0.0
checking for references to /build in /nix/store/hdiwc1pali7x1d22lrd6la33slm4150j-libdvdnav-6.0.0...
/nix/store/hdiwc1pali7x1d22lrd6la33slm4150j-libdvdnav-6.0.0
/nix/store/lz4n1lydyi9x35xmknxma8zh6n8m22lx-libdvdread-6.0.0
```
