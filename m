From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reiserfsprogs: fix cross compilation
Date: Tue, 27 Nov 2018 21:24:12 +0000
Message-ID: <51144.c442222455@nixpkgs.nixlore.dev>
In-Reply-To: <51144@nixpkgs.nixlore.dev>
References: <51144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51144#issuecomment-442222455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51144&attempt_id=76870d04-a5ba-4c44-8447-2625d67b06d9)

Attempted: reiserfsprogs

Partial log (click to expand)
```
shrinking /nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24/sbin/mkreiserfs
shrinking /nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24/sbin/reiserfstune
shrinking /nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24/sbin/reiserfsck
gzipping man pages under /nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24/share/man/
strip is /nix/store/s2w9vjvw4m3g4cg0g7kc89nxrb8i6amm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24/sbin
patching script interpreter paths in /nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24
checking for references to /build/ in /nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24...
moving /nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24/sbin/* to /nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24/bin
/nix/store/37raq63y32jy2vs6kd83iyhwg7ygs8w5-reiserfsprogs-3.6.24
```
