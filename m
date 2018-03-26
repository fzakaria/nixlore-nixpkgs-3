From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: apply upstream patches to fix w/musl
Date: Mon, 26 Mar 2018 19:08:58 +0000
Message-ID: <37884.c376278042@nixpkgs.nixlore.dev>
In-Reply-To: <37884@nixpkgs.nixlore.dev>
References: <37884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37884#issuecomment-376278042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37884&attempt_id=1e488843-6e96-4946-991f-8a5c565a5f93)

Attempted: nilfs-utils

Partial log (click to expand)
```
shrinking /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/sbin/umount.nilfs2
shrinking /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/sbin/nilfs-tune
shrinking /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/sbin/nilfs-clean
shrinking /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/sbin/nilfs-resize
gzipping man pages under /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/lib  /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/bin  /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/sbin
patching script interpreter paths in /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7
checking for references to /build in /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7...
moving /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/sbin/* to /nix/store/v3lhl89n8a27xv3p8w302q7nf71w4pvb-nilfs-utils-2.2.7/bin
```
