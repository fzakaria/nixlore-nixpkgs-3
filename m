From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.25.8 -> 1.25.10
Date: Fri, 09 Mar 2018 16:11:35 +0000
Message-ID: <36623.c371858162@nixpkgs.nixlore.dev>
In-Reply-To: <36623@nixpkgs.nixlore.dev>
References: <36623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36623#issuecomment-371858162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36623&attempt_id=c4781e54-83e0-441a-aa2e-de496b62419f)

Partial log (click to expand)
```
 /nix/store/ymcv585sxlnijvi89cz2yydlzcvf9hza-coreutils-8.29/bin/install -c -m 644 src/libmpg123/mpg123.h src/libout123/out123.h '/nix/store/5k76kfal684ys69ljcpfb5kff17vly9j-mpg123-1.25.10/include'
 /nix/store/ymcv585sxlnijvi89cz2yydlzcvf9hza-coreutils-8.29/bin/mkdir -p '/nix/store/5k76kfal684ys69ljcpfb5kff17vly9j-mpg123-1.25.10/lib/pkgconfig'
 /nix/store/ymcv585sxlnijvi89cz2yydlzcvf9hza-coreutils-8.29/bin/install -c -m 644 libmpg123.pc libout123.pc '/nix/store/5k76kfal684ys69ljcpfb5kff17vly9j-mpg123-1.25.10/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-mpg123-1.25.10.drv-0/mpg123-1.25.10'
post-installation fixup
gzipping man pages under /nix/store/5k76kfal684ys69ljcpfb5kff17vly9j-mpg123-1.25.10/share/man/
strip is /nix/store/sd1yb0p2yx3ak2qkz1a687zw5zlmbnzg-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5k76kfal684ys69ljcpfb5kff17vly9j-mpg123-1.25.10/lib  /nix/store/5k76kfal684ys69ljcpfb5kff17vly9j-mpg123-1.25.10/bin
patching script interpreter paths in /nix/store/5k76kfal684ys69ljcpfb5kff17vly9j-mpg123-1.25.10
/nix/store/5k76kfal684ys69ljcpfb5kff17vly9j-mpg123-1.25.10
```
