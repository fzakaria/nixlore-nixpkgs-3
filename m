From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmng: 2.0.2 -> 2.0.3
Date: Tue, 27 Feb 2018 12:13:32 +0000
Message-ID: <35788.c368854430@nixpkgs.nixlore.dev>
In-Reply-To: <35788@nixpkgs.nixlore.dev>
References: <35788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35788#issuecomment-368854430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35788&attempt_id=1e67f9b2-360a-4163-a22f-c153dcfe1d07)

Partial log (click to expand)
```
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/61hgl37rj2gx5svi96paq0zdsps79998-libmng-2.0.3-dev/lib
patching script interpreter paths in /nix/store/61hgl37rj2gx5svi96paq0zdsps79998-libmng-2.0.3-dev
checking for references to /build in /nix/store/61hgl37rj2gx5svi96paq0zdsps79998-libmng-2.0.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/src9ryzl09hjd95bqh7vmjkqrb50mpy0-libmng-2.0.3-devdoc
gzipping man pages under /nix/store/src9ryzl09hjd95bqh7vmjkqrb50mpy0-libmng-2.0.3-devdoc/share/man/
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/src9ryzl09hjd95bqh7vmjkqrb50mpy0-libmng-2.0.3-devdoc
checking for references to /build in /nix/store/src9ryzl09hjd95bqh7vmjkqrb50mpy0-libmng-2.0.3-devdoc...
/nix/store/fdjkab3k6jxlw2zpwh12js63grb8kd4r-libmng-2.0.3
```
