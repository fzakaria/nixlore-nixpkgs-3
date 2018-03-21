From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.luazlib: 1.1 -> 1.2
Date: Wed, 21 Mar 2018 01:26:32 +0000
Message-ID: <37504.c374810821@nixpkgs.nixlore.dev>
In-Reply-To: <37504@nixpkgs.nixlore.dev>
References: <37504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37504#issuecomment-374810821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37504&attempt_id=42a15e5b-7ddb-4624-9b38-2b171e561252)

Attempted: lua52Packages.luazlib

Partial log (click to expand)
```
make[1]: 'zlib.so' is up to date.
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nf5cxj4xvhsm518xh6vlyb5vi0v678ss-lua5.2-zlib-1.2
shrinking /nix/store/nf5cxj4xvhsm518xh6vlyb5vi0v678ss-lua5.2-zlib-1.2/lib/lua/5.2/zlib.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nf5cxj4xvhsm518xh6vlyb5vi0v678ss-lua5.2-zlib-1.2/lib
patching script interpreter paths in /nix/store/nf5cxj4xvhsm518xh6vlyb5vi0v678ss-lua5.2-zlib-1.2
checking for references to /build in /nix/store/nf5cxj4xvhsm518xh6vlyb5vi0v678ss-lua5.2-zlib-1.2...
/nix/store/nf5cxj4xvhsm518xh6vlyb5vi0v678ss-lua5.2-zlib-1.2
```
