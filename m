From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.luazlib: 1.1 -> 1.2
Date: Tue, 20 Mar 2018 23:57:10 +0000
Message-ID: <37504.c374797175@nixpkgs.nixlore.dev>
In-Reply-To: <37504@nixpkgs.nixlore.dev>
References: <37504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37504#issuecomment-374797175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37504&attempt_id=228b7daa-394b-4733-80c4-5b046f8f426d)

Attempted: lua52Packages.luazlib

Partial log (click to expand)
```
make[1]: 'zlib.so' is up to date.
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kijpj3vvj7qxd91kjlwdkjpq939s67wy-lua5.2-zlib-1.2
shrinking /nix/store/kijpj3vvj7qxd91kjlwdkjpq939s67wy-lua5.2-zlib-1.2/lib/lua/5.2/zlib.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kijpj3vvj7qxd91kjlwdkjpq939s67wy-lua5.2-zlib-1.2/lib
patching script interpreter paths in /nix/store/kijpj3vvj7qxd91kjlwdkjpq939s67wy-lua5.2-zlib-1.2
checking for references to /build in /nix/store/kijpj3vvj7qxd91kjlwdkjpq939s67wy-lua5.2-zlib-1.2...
/nix/store/kijpj3vvj7qxd91kjlwdkjpq939s67wy-lua5.2-zlib-1.2
```
