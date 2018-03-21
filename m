From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86videovesa: 2.3.4 -> 2.4.0
Date: Wed, 21 Mar 2018 14:33:26 +0000
Message-ID: <37570.c374958157@nixpkgs.nixlore.dev>
In-Reply-To: <37570@nixpkgs.nixlore.dev>
References: <37570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37570#issuecomment-374958157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37570&attempt_id=8b6d556b-beb3-4f7d-b2b1-016ef31b75fa)

Attempted: xorg.xf86videovesa

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kjn9cmby4jbw2g5csi7v1bwdgsv6d87f-xf86-video-vesa-2.4.0
shrinking /nix/store/kjn9cmby4jbw2g5csi7v1bwdgsv6d87f-xf86-video-vesa-2.4.0/lib/xorg/modules/drivers/vesa_drv.so
gzipping man pages under /nix/store/kjn9cmby4jbw2g5csi7v1bwdgsv6d87f-xf86-video-vesa-2.4.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kjn9cmby4jbw2g5csi7v1bwdgsv6d87f-xf86-video-vesa-2.4.0/lib
patching script interpreter paths in /nix/store/kjn9cmby4jbw2g5csi7v1bwdgsv6d87f-xf86-video-vesa-2.4.0
checking for references to /build in /nix/store/kjn9cmby4jbw2g5csi7v1bwdgsv6d87f-xf86-video-vesa-2.4.0...
/nix/store/kjn9cmby4jbw2g5csi7v1bwdgsv6d87f-xf86-video-vesa-2.4.0
```
