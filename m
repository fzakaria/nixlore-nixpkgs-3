From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jansson: 2.10 -> 2.11
Date: Tue, 27 Feb 2018 03:28:49 +0000
Message-ID: <35725.c368735391@nixpkgs.nixlore.dev>
In-Reply-To: <35725@nixpkgs.nixlore.dev>
References: <35725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35725#issuecomment-368735391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35725&attempt_id=6789cc07-5603-4ecd-9256-303e2ca8505c)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/jansson-2.11'
make[1]: Leaving directory '/build/jansson-2.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6zwpm8i5mg8f30h2m1dxh1zr4rsgawi0-jansson-2.11
shrinking /nix/store/6zwpm8i5mg8f30h2m1dxh1zr4rsgawi0-jansson-2.11/lib/libjansson.so.4.11.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6zwpm8i5mg8f30h2m1dxh1zr4rsgawi0-jansson-2.11/lib
patching script interpreter paths in /nix/store/6zwpm8i5mg8f30h2m1dxh1zr4rsgawi0-jansson-2.11
checking for references to /build in /nix/store/6zwpm8i5mg8f30h2m1dxh1zr4rsgawi0-jansson-2.11...
/nix/store/6zwpm8i5mg8f30h2m1dxh1zr4rsgawi0-jansson-2.11
```
