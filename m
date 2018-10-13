From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-cairo: 1.4.1 -> 1.10.0
Date: Sat, 13 Oct 2018 13:59:31 +0000
Message-ID: <48321.c429544290@nixpkgs.nixlore.dev>
In-Reply-To: <48321@nixpkgs.nixlore.dev>
References: <48321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48321#issuecomment-429544290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48321&attempt_id=453f8f1e-ebea-4b21-8d7f-5b5498f5fb98)

Attempted: guile-cairo

Partial log (click to expand)
```
make[2]: Leaving directory '/build/guile-cairo-1.10.0'
make[1]: Leaving directory '/build/guile-cairo-1.10.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yxf7750vhz41lh87d092i8jkknjb8hzp-guile-cairo-1.10.0
shrinking /nix/store/yxf7750vhz41lh87d092i8jkknjb8hzp-guile-cairo-1.10.0/lib/libguile-cairo.so.0.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yxf7750vhz41lh87d092i8jkknjb8hzp-guile-cairo-1.10.0/lib
patching script interpreter paths in /nix/store/yxf7750vhz41lh87d092i8jkknjb8hzp-guile-cairo-1.10.0
checking for references to /build in /nix/store/yxf7750vhz41lh87d092i8jkknjb8hzp-guile-cairo-1.10.0...
```
