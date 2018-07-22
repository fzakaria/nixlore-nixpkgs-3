From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.8 -> 1.9
Date: Sun, 22 Jul 2018 03:45:34 +0000
Message-ID: <43950.c406838914@nixpkgs.nixlore.dev>
In-Reply-To: <43950@nixpkgs.nixlore.dev>
References: <43950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43950#issuecomment-406838914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43950&attempt_id=15b0454b-f686-4286-be49-38c3a322be1e)

Attempted: bcftools

Partial log (click to expand)
```
shrinking /nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9/libexec/bcftools/ad-bias.so
shrinking /nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9/libexec/bcftools/GTsubset.so
shrinking /nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9/libexec/bcftools/GTisec.so
shrinking /nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9/bin/bcftools
gzipping man pages under /nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9/libexec  /nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9/bin
patching script interpreter paths in /nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9
checking for references to /build in /nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9...
/nix/store/ws7q6lgbimr5s5z6j8jy8flgg4smg9zp-bcftools-1.9
```
