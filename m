From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: build with dns query support
Date: Sat, 19 May 2018 22:10:03 +0000
Message-ID: <40796.c390435927@nixpkgs.nixlore.dev>
In-Reply-To: <40796@nixpkgs.nixlore.dev>
References: <40796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40796#issuecomment-390435927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40796&attempt_id=df3a9e7b-04a2-44ec-a25a-75606b19355a)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6/lib/libpci.so.3.5.6
shrinking /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6/sbin/lspci
shrinking /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6/sbin/setpci
gzipping man pages under /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6/lib  /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6/sbin
patching script interpreter paths in /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6
checking for references to /build in /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6...
moving /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6/sbin/* to /nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6/bin
/nix/store/dfq79afyk3hn8pxl1vs656j3dxjs5xa3-pciutils-3.5.6
```
