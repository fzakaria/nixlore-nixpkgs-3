From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm dda 2018-07-15
Date: Sun, 15 Jul 2018 21:30:09 +0000
Message-ID: <43578.c405119803@nixpkgs.nixlore.dev>
In-Reply-To: <43578@nixpkgs.nixlore.dev>
References: <43578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43578#issuecomment-405119803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43578&attempt_id=8aeb110a-7e1f-4ecd-af71-5afc64804919)

Attempted: cataclysm-dda-git

Partial log (click to expand)
```
mkdir -p /nix/store/85l1kga62c5wxhzcs82ry2nwfj0qi36g-cataclysm-dda-git-2018-07-15/share/locale
LOCALE_DIR=/nix/store/85l1kga62c5wxhzcs82ry2nwfj0qi36g-cataclysm-dda-git-2018-07-15/share/locale lang/compile_mo.sh all
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/85l1kga62c5wxhzcs82ry2nwfj0qi36g-cataclysm-dda-git-2018-07-15
shrinking /nix/store/85l1kga62c5wxhzcs82ry2nwfj0qi36g-cataclysm-dda-git-2018-07-15/bin/cataclysm-tiles
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/85l1kga62c5wxhzcs82ry2nwfj0qi36g-cataclysm-dda-git-2018-07-15/bin
patching script interpreter paths in /nix/store/85l1kga62c5wxhzcs82ry2nwfj0qi36g-cataclysm-dda-git-2018-07-15
checking for references to /build in /nix/store/85l1kga62c5wxhzcs82ry2nwfj0qi36g-cataclysm-dda-git-2018-07-15...
/nix/store/85l1kga62c5wxhzcs82ry2nwfj0qi36g-cataclysm-dda-git-2018-07-15
```
