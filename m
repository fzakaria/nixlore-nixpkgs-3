From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libmspack: 0.6alpha -> 0.7.1alpha
Date: Thu, 16 Aug 2018 08:02:03 +0000
Message-ID: <45094.c413460467@nixpkgs.nixlore.dev>
In-Reply-To: <45094@nixpkgs.nixlore.dev>
References: <45094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45094#issuecomment-413460467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45094&attempt_id=1b07d001-2738-43dd-8b57-c8b3b38a8b07)

Attempted: libmspack

Partial log (click to expand)
```
shrinking /nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha/bin/oabextract
shrinking /nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha/bin/msexpand
shrinking /nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha/bin/chmextract
shrinking /nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha/bin/cabrip
shrinking /nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha/lib/libmspack.so.0.1.0
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha/lib  /nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha/bin
patching script interpreter paths in /nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha
checking for references to /build in /nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha...
/nix/store/n934fxm9nhxskm3l6lklx7syi425jfxb-libmspack-0.7.1alpha
```
