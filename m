From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Sat, 18 Aug 2018 11:58:23 +0000
Message-ID: <45299.c414052979@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-414052979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45299&attempt_id=6d0785d8-de3d-486f-b773-e55fe717f56b)

Attempted: gf2x

Partial log (click to expand)
```
make[2]: Leaving directory '/build/gf2x-1.2/tests'
make[1]: Leaving directory '/build/gf2x-1.2/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iih9w4f49azan2md11il9qk3qys5wb8c-gf2x-1.2
shrinking /nix/store/iih9w4f49azan2md11il9qk3qys5wb8c-gf2x-1.2/lib/libgf2x.so.1.0.2
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iih9w4f49azan2md11il9qk3qys5wb8c-gf2x-1.2/lib
patching script interpreter paths in /nix/store/iih9w4f49azan2md11il9qk3qys5wb8c-gf2x-1.2
checking for references to /build in /nix/store/iih9w4f49azan2md11il9qk3qys5wb8c-gf2x-1.2...
/nix/store/iih9w4f49azan2md11il9qk3qys5wb8c-gf2x-1.2
```
