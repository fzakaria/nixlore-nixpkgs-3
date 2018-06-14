From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forkstat: 0.02.02 -> 0.02.03
Date: Thu, 14 Jun 2018 15:07:58 +0000
Message-ID: <42016.c397329820@nixpkgs.nixlore.dev>
In-Reply-To: <42016@nixpkgs.nixlore.dev>
References: <42016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42016#issuecomment-397329820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42016&attempt_id=d43e4e20-98d8-4e0f-bf02-1d31aa890c6e)

Attempted: forkstat

Partial log (click to expand)
```
cp forkstat.8.gz /nix/store/gyashbyahadddg47azxlif3shr1ab84m-forkstat-0.02.03/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gyashbyahadddg47azxlif3shr1ab84m-forkstat-0.02.03
shrinking /nix/store/gyashbyahadddg47azxlif3shr1ab84m-forkstat-0.02.03/bin/forkstat
gzipping man pages under /nix/store/gyashbyahadddg47azxlif3shr1ab84m-forkstat-0.02.03/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gyashbyahadddg47azxlif3shr1ab84m-forkstat-0.02.03/bin
patching script interpreter paths in /nix/store/gyashbyahadddg47azxlif3shr1ab84m-forkstat-0.02.03
checking for references to /build in /nix/store/gyashbyahadddg47azxlif3shr1ab84m-forkstat-0.02.03...
/nix/store/gyashbyahadddg47azxlif3shr1ab84m-forkstat-0.02.03
```
