From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] libdrm: 2.4.94 -> 2.4.95, use meson
Date: Thu, 11 Oct 2018 18:12:39 +0000
Message-ID: <48218.c429062629@nixpkgs.nixlore.dev>
In-Reply-To: <48218@nixpkgs.nixlore.dev>
References: <48218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48218#issuecomment-429062629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48218&attempt_id=6888a4a9-ee78-4488-bc93-6869efc95f79)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/knkdbcl2xma29qj6s3dyya5q3m1dd5d2-libdrm-2.4.95-bin/bin/modetest
shrinking /nix/store/knkdbcl2xma29qj6s3dyya5q3m1dd5d2-libdrm-2.4.95-bin/bin/proptest
shrinking /nix/store/knkdbcl2xma29qj6s3dyya5q3m1dd5d2-libdrm-2.4.95-bin/bin/modeprint
shrinking /nix/store/knkdbcl2xma29qj6s3dyya5q3m1dd5d2-libdrm-2.4.95-bin/bin/kms-universal-planes
shrinking /nix/store/knkdbcl2xma29qj6s3dyya5q3m1dd5d2-libdrm-2.4.95-bin/bin/kms-steal-crtc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/knkdbcl2xma29qj6s3dyya5q3m1dd5d2-libdrm-2.4.95-bin/bin
patching script interpreter paths in /nix/store/knkdbcl2xma29qj6s3dyya5q3m1dd5d2-libdrm-2.4.95-bin
checking for references to /build in /nix/store/knkdbcl2xma29qj6s3dyya5q3m1dd5d2-libdrm-2.4.95-bin...
/nix/store/bl9vx4bjzyvpvx8gsxam3qx4xy80k6cx-libdrm-2.4.95
```
