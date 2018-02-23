From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: fix build with upstream patch
Date: Fri, 23 Feb 2018 04:15:10 +0000
Message-ID: <35333.c367905027@nixpkgs.nixlore.dev>
In-Reply-To: <35333@nixpkgs.nixlore.dev>
References: <35333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35333#issuecomment-367905027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35333&attempt_id=d6bfe7f0-0e0f-40e8-b847-05670b11a00f)

Partial log (click to expand)
```
shrinking /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35/sbin/connmand-wait-online
shrinking /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35/sbin/connmand
shrinking /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35/bin/connmanctl
gzipping man pages under /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35/lib  /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35/bin  /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35/sbin
patching script interpreter paths in /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35
checking for references to /build in /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35...
moving /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35/sbin/* to /nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35/bin
/nix/store/c2wrimhm3grys0lihfnv07x7fd3dma38-connman-1.35
```
