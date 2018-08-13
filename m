From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntl: darwin support
Date: Mon, 13 Aug 2018 21:04:25 +0000
Message-ID: <44995.c412663725@nixpkgs.nixlore.dev>
In-Reply-To: <44995@nixpkgs.nixlore.dev>
References: <44995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44995#issuecomment-412663725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44995&attempt_id=5cf2ab2d-d518-4cc8-8bd1-c619ff77c244)

Attempted: ntl

Partial log (click to expand)
```
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/drh3kg93fap416k2xb4v1b1xi5hlvkb3-ntl-11.2.1
shrinking /nix/store/drh3kg93fap416k2xb4v1b1xi5hlvkb3-ntl-11.2.1/lib/libntl.so.38.0.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/drh3kg93fap416k2xb4v1b1xi5hlvkb3-ntl-11.2.1/lib
patching script interpreter paths in /nix/store/drh3kg93fap416k2xb4v1b1xi5hlvkb3-ntl-11.2.1
checking for references to /build in /nix/store/drh3kg93fap416k2xb4v1b1xi5hlvkb3-ntl-11.2.1...
/nix/store/drh3kg93fap416k2xb4v1b1xi5hlvkb3-ntl-11.2.1
```
