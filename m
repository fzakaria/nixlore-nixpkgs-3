From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: incorporate 4k-alignment option patch
Date: Sat, 17 Nov 2018 15:44:09 +0000
Message-ID: <49200.c439626336@nixpkgs.nixlore.dev>
In-Reply-To: <49200@nixpkgs.nixlore.dev>
References: <49200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49200#issuecomment-439626336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49200&attempt_id=c9bb795c-b161-4f9d-974e-504c5fa946b8)

Attempted: squashfsTools

Partial log (click to expand)
```
cp unsquashfs /nix/store/g2hp4h6x0dd14pz5dr2yacy1x32gwm9z-squashfs-4.4dev/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g2hp4h6x0dd14pz5dr2yacy1x32gwm9z-squashfs-4.4dev
shrinking /nix/store/g2hp4h6x0dd14pz5dr2yacy1x32gwm9z-squashfs-4.4dev/bin/unsquashfs
shrinking /nix/store/g2hp4h6x0dd14pz5dr2yacy1x32gwm9z-squashfs-4.4dev/bin/mksquashfs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2hp4h6x0dd14pz5dr2yacy1x32gwm9z-squashfs-4.4dev/bin
patching script interpreter paths in /nix/store/g2hp4h6x0dd14pz5dr2yacy1x32gwm9z-squashfs-4.4dev
checking for references to /build in /nix/store/g2hp4h6x0dd14pz5dr2yacy1x32gwm9z-squashfs-4.4dev...
/nix/store/g2hp4h6x0dd14pz5dr2yacy1x32gwm9z-squashfs-4.4dev
```
