From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: 2.3.2 -> 2.3.3
Date: Sun, 25 Feb 2018 11:36:13 +0000
Message-ID: <35535.c368302199@nixpkgs.nixlore.dev>
In-Reply-To: <35535@nixpkgs.nixlore.dev>
References: <35535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35535#issuecomment-368302199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35535&attempt_id=5c6cf845-d0bd-475b-8c72-7d66781193dd)

Partial log (click to expand)
```
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ns4658jz2pfr2yfxk9b0h1bx0npdj9n9-tig-2.3.3
shrinking /nix/store/ns4658jz2pfr2yfxk9b0h1bx0npdj9n9-tig-2.3.3/bin/.tig-wrapped
gzipping man pages under /nix/store/ns4658jz2pfr2yfxk9b0h1bx0npdj9n9-tig-2.3.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ns4658jz2pfr2yfxk9b0h1bx0npdj9n9-tig-2.3.3/bin
patching script interpreter paths in /nix/store/ns4658jz2pfr2yfxk9b0h1bx0npdj9n9-tig-2.3.3
checking for references to /build in /nix/store/ns4658jz2pfr2yfxk9b0h1bx0npdj9n9-tig-2.3.3...
/nix/store/ns4658jz2pfr2yfxk9b0h1bx0npdj9n9-tig-2.3.3
```
