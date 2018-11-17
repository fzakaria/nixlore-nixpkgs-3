From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: incorporate 4k-alignment option patch
Date: Sat, 17 Nov 2018 15:44:02 +0000
Message-ID: <49200.c439626323@nixpkgs.nixlore.dev>
In-Reply-To: <49200@nixpkgs.nixlore.dev>
References: <49200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49200#issuecomment-439626323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49200&attempt_id=9500f8db-f3ea-41f3-919b-a2fbc7af57d3)

Attempted: squashfsTools

Partial log (click to expand)
```
installing
install flags: SHELL=/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash XZ_SUPPORT=1 INSTALL_DIR=\$\{out\}/bin install
mkdir -p /nix/store/h8j3xnqad7m7zw3qlw2vwx32djwwfygx-squashfs-4.4dev/bin
cp mksquashfs /nix/store/h8j3xnqad7m7zw3qlw2vwx32djwwfygx-squashfs-4.4dev/bin
cp unsquashfs /nix/store/h8j3xnqad7m7zw3qlw2vwx32djwwfygx-squashfs-4.4dev/bin
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8j3xnqad7m7zw3qlw2vwx32djwwfygx-squashfs-4.4dev/bin
patching script interpreter paths in /nix/store/h8j3xnqad7m7zw3qlw2vwx32djwwfygx-squashfs-4.4dev
/nix/store/h8j3xnqad7m7zw3qlw2vwx32djwwfygx-squashfs-4.4dev
```
