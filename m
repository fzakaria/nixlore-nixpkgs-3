From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfig: 3.2.5b -> 3.2.7a
Date: Mon, 20 Aug 2018 05:21:29 +0000
Message-ID: <45354.c414200239@nixpkgs.nixlore.dev>
In-Reply-To: <45354@nixpkgs.nixlore.dev>
References: <45354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45354#issuecomment-414200239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45354&attempt_id=fa6638a3-029a-4877-bf8a-a471aadbf336)

Attempted: xfig

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xfig-3.2.7a'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i2b9lqwrfgh0xzsdhqcqrg3l5pc8xsb4-xfig-3.2.7a
shrinking /nix/store/i2b9lqwrfgh0xzsdhqcqrg3l5pc8xsb4-xfig-3.2.7a/bin/.xfig-wrapped
gzipping man pages under /nix/store/i2b9lqwrfgh0xzsdhqcqrg3l5pc8xsb4-xfig-3.2.7a/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i2b9lqwrfgh0xzsdhqcqrg3l5pc8xsb4-xfig-3.2.7a/bin
patching script interpreter paths in /nix/store/i2b9lqwrfgh0xzsdhqcqrg3l5pc8xsb4-xfig-3.2.7a
checking for references to /build in /nix/store/i2b9lqwrfgh0xzsdhqcqrg3l5pc8xsb4-xfig-3.2.7a...
/nix/store/i2b9lqwrfgh0xzsdhqcqrg3l5pc8xsb4-xfig-3.2.7a
```
