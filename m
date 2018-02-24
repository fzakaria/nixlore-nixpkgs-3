From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 10.60 -> 10.80
Date: Sat, 24 Feb 2018 09:34:47 +0000
Message-ID: <35455.c368215237@nixpkgs.nixlore.dev>
In-Reply-To: <35455@nixpkgs.nixlore.dev>
References: <35455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35455#issuecomment-368215237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35455&attempt_id=2815b1b5-5217-4e0c-a66c-250112b72a24)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xdin3mrk38n6m6klq5v7279mwbglzriq-perl-Image-ExifTool-10.80/lib  /nix/store/xdin3mrk38n6m6klq5v7279mwbglzriq-perl-Image-ExifTool-10.80/bin
patching script interpreter paths in /nix/store/xdin3mrk38n6m6klq5v7279mwbglzriq-perl-Image-ExifTool-10.80
checking for references to /build in /nix/store/xdin3mrk38n6m6klq5v7279mwbglzriq-perl-Image-ExifTool-10.80...
shrinking RPATHs of ELF executables and libraries in /nix/store/0p8iq42i0cnh50v0q0d62rjf7kbbf3j1-perl-Image-ExifTool-10.80-devdoc
gzipping man pages under /nix/store/0p8iq42i0cnh50v0q0d62rjf7kbbf3j1-perl-Image-ExifTool-10.80-devdoc/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/0p8iq42i0cnh50v0q0d62rjf7kbbf3j1-perl-Image-ExifTool-10.80-devdoc
checking for references to /build in /nix/store/0p8iq42i0cnh50v0q0d62rjf7kbbf3j1-perl-Image-ExifTool-10.80-devdoc...
/nix/store/xdin3mrk38n6m6klq5v7279mwbglzriq-perl-Image-ExifTool-10.80
```
