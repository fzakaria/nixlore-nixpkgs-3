From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86videoati: 7.9.0 -> 18.0.1
Date: Wed, 21 Mar 2018 14:25:36 +0000
Message-ID: <37569.c374955283@nixpkgs.nixlore.dev>
In-Reply-To: <37569@nixpkgs.nixlore.dev>
References: <37569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37569#issuecomment-374955283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37569&attempt_id=1ae37082-fa5f-49f2-bcc7-b55948105271)

Attempted: xorg.xf86videoati

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ldxhq4l2j4hvim5v474g6vs1xhs1lq23-xf86-video-ati-18.0.1
shrinking /nix/store/ldxhq4l2j4hvim5v474g6vs1xhs1lq23-xf86-video-ati-18.0.1/lib/xorg/modules/drivers/radeon_drv.so
shrinking /nix/store/ldxhq4l2j4hvim5v474g6vs1xhs1lq23-xf86-video-ati-18.0.1/lib/xorg/modules/drivers/ati_drv.so
gzipping man pages under /nix/store/ldxhq4l2j4hvim5v474g6vs1xhs1lq23-xf86-video-ati-18.0.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ldxhq4l2j4hvim5v474g6vs1xhs1lq23-xf86-video-ati-18.0.1/lib
patching script interpreter paths in /nix/store/ldxhq4l2j4hvim5v474g6vs1xhs1lq23-xf86-video-ati-18.0.1
checking for references to /build in /nix/store/ldxhq4l2j4hvim5v474g6vs1xhs1lq23-xf86-video-ati-18.0.1...
/nix/store/ldxhq4l2j4hvim5v474g6vs1xhs1lq23-xf86-video-ati-18.0.1
```
