From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 04:50:12 +0000
Message-ID: <51180.c442705586@nixpkgs.nixlore.dev>
In-Reply-To: <51180@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#issuecomment-442705586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51180&attempt_id=5bc6142b-8e55-4ee5-92aa-d68b59d483e7)

Attempted: cups, luaPackages.luasocket, xorg.libX11, xorg.libXv

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/959p8w9zap0g7w2a3pl22q8wj2crk55j-libusb-1.0.22/lib
patching script interpreter paths in /nix/store/959p8w9zap0g7w2a3pl22q8wj2crk55j-libusb-1.0.22
checking for references to /build/ in /nix/store/959p8w9zap0g7w2a3pl22q8wj2crk55j-libusb-1.0.22...
shrinking RPATHs of ELF executables and libraries in /nix/store/2vyd9pim99sa9fzham188r2d25j8wz86-libusb-1.0.22-dev
strip is /nix/store/6yjvaipy9zffribmc4l13c7i8k19ama5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2vyd9pim99sa9fzham188r2d25j8wz86-libusb-1.0.22-dev/lib
patching script interpreter paths in /nix/store/2vyd9pim99sa9fzham188r2d25j8wz86-libusb-1.0.22-dev
checking for references to /build/ in /nix/store/2vyd9pim99sa9fzham188r2d25j8wz86-libusb-1.0.22-dev...
cannot build derivation '/nix/store/aj4c91zkxiv9l2zci1g85fnd9p8n0xdg-cups-2.2.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/aj4c91zkxiv9l2zci1g85fnd9p8n0xdg-cups-2.2.6.drv' failed
```
