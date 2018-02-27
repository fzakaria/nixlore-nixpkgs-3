From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpipeline: 1.4.1 -> 1.5.0
Date: Tue, 27 Feb 2018 05:57:14 +0000
Message-ID: <35795.c368756670@nixpkgs.nixlore.dev>
In-Reply-To: <35795@nixpkgs.nixlore.dev>
References: <35795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35795#issuecomment-368756670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35795&attempt_id=f53ca3fe-378e-4b1f-8910-bc62856b79bd)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpipeline-1.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hb36vmi7dffmdrch4sdlzbyap3kcahwi-libpipeline-1.5.0
shrinking /nix/store/hb36vmi7dffmdrch4sdlzbyap3kcahwi-libpipeline-1.5.0/lib/libpipeline.so.1.5.0
gzipping man pages under /nix/store/hb36vmi7dffmdrch4sdlzbyap3kcahwi-libpipeline-1.5.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hb36vmi7dffmdrch4sdlzbyap3kcahwi-libpipeline-1.5.0/lib
patching script interpreter paths in /nix/store/hb36vmi7dffmdrch4sdlzbyap3kcahwi-libpipeline-1.5.0
checking for references to /build in /nix/store/hb36vmi7dffmdrch4sdlzbyap3kcahwi-libpipeline-1.5.0...
/nix/store/hb36vmi7dffmdrch4sdlzbyap3kcahwi-libpipeline-1.5.0
```
