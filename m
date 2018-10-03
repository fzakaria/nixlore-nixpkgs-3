From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiredis: 0.13.3 -> 0.14.0
Date: Wed, 03 Oct 2018 19:02:35 +0000
Message-ID: <47793.c426759047@nixpkgs.nixlore.dev>
In-Reply-To: <47793@nixpkgs.nixlore.dev>
References: <47793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47793#issuecomment-426759047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47793&attempt_id=0cad9efb-3a4b-4cad-8088-30fad49700ab)

Attempted: hiredis

Partial log (click to expand)
```
cp -pPR libhiredis.dylib /nix/store/xswivmf0gf7l5crzs7v543pg5nmdfb0l-hiredis-0.14.0/lib/libhiredis.0.14.dylib
cd /nix/store/xswivmf0gf7l5crzs7v543pg5nmdfb0l-hiredis-0.14.0/lib && ln -sf libhiredis.0.14.dylib libhiredis.dylib
cp -pPR libhiredis.a /nix/store/xswivmf0gf7l5crzs7v543pg5nmdfb0l-hiredis-0.14.0/lib
mkdir -p /nix/store/xswivmf0gf7l5crzs7v543pg5nmdfb0l-hiredis-0.14.0/lib/pkgconfig
cp -pPR hiredis.pc /nix/store/xswivmf0gf7l5crzs7v543pg5nmdfb0l-hiredis-0.14.0/lib/pkgconfig
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xswivmf0gf7l5crzs7v543pg5nmdfb0l-hiredis-0.14.0/lib
patching script interpreter paths in /nix/store/xswivmf0gf7l5crzs7v543pg5nmdfb0l-hiredis-0.14.0
/nix/store/xswivmf0gf7l5crzs7v543pg5nmdfb0l-hiredis-0.14.0
```
