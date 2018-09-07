From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htslib: 1.7 -> 1.9
Date: Fri, 07 Sep 2018 03:28:25 +0000
Message-ID: <46270.c419311182@nixpkgs.nixlore.dev>
In-Reply-To: <46270@nixpkgs.nixlore.dev>
References: <46270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46270#issuecomment-419311182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46270&attempt_id=fbe8ade5-9d66-404c-b1d9-b44ed30813d4)

Attempted: htslib

Partial log (click to expand)
```
shrinking /nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9/lib/libhts.so.1.9
shrinking /nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9/bin/tabix
shrinking /nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9/bin/htsfile
shrinking /nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9/bin/bgzip
gzipping man pages under /nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9/lib  /nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9/bin
patching script interpreter paths in /nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9
checking for references to /build in /nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9...
/nix/store/8pf47w5zxdvvf0n0550hdkh6kzj96kkw-htslib-1.9
```
