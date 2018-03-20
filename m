From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.luazlib: 1.1 -> 1.2
Date: Tue, 20 Mar 2018 23:48:53 +0000
Message-ID: <37504.c374795705@nixpkgs.nixlore.dev>
In-Reply-To: <37504@nixpkgs.nixlore.dev>
References: <37504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37504#issuecomment-374795705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37504&attempt_id=3e1b4c91-ce1f-44e0-aaa6-fd0f1aee90df)

Attempted: lua52Packages.luazlib

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash PREFIX=\$\(out\) LUA_LIBDIR=\$\(out\)/lib/lua/5.2 LUA_INC=-I/nix/store/x07asxaa1m2giq1dlwqk5a5rmvqjm0mm-lua-5.2.3/include macosx LUAPATH=/nix/store/hfvgcwhwqygqyfba0xwhz42wkfyx2z8g-lua5.2-zlib-1.2/share/lua/5.2 LUACPATH=/nix/store/hfvgcwhwqygqyfba0xwhz42wkfyx2z8g-lua5.2-zlib-1.2/lib/lua/5.2 INCDIR=-I/nix/store/x07asxaa1m2giq1dlwqk5a5rmvqjm0mm-lua-5.2.3/include LIBDIR=-L/nix/store/x07asxaa1m2giq1dlwqk5a5rmvqjm0mm-lua-5.2.3/lib
cp zlib.so /nix/store/hfvgcwhwqygqyfba0xwhz42wkfyx2z8g-lua5.2-zlib-1.2/lib/lua/5.2
make[1]: Entering directory '/private/tmp/nix-build-lua5.2-zlib-1.2.drv-0/source'
make[1]: 'zlib.so' is up to date.
make[1]: Leaving directory '/private/tmp/nix-build-lua5.2-zlib-1.2.drv-0/source'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfvgcwhwqygqyfba0xwhz42wkfyx2z8g-lua5.2-zlib-1.2/lib
patching script interpreter paths in /nix/store/hfvgcwhwqygqyfba0xwhz42wkfyx2z8g-lua5.2-zlib-1.2
/nix/store/hfvgcwhwqygqyfba0xwhz42wkfyx2z8g-lua5.2-zlib-1.2
```
