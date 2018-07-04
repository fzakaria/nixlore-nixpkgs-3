From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.3 -> 1.21.0
Date: Wed, 04 Jul 2018 12:17:48 +0000
Message-ID: <42986.c402462003@nixpkgs.nixlore.dev>
In-Reply-To: <42986@nixpkgs.nixlore.dev>
References: <42986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42986#issuecomment-402462003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42986&attempt_id=6eb73f0b-187f-441c-a70e-d9fa95a3171a)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/lqnf05qdjshwijs9dr3klzk31y4qkj2g-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/qly6nj5bz0ylnb2rb7yhjdp728qgsc5l-libuv-1.21.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qly6nj5bz0ylnb2rb7yhjdp728qgsc5l-libuv-1.21.0
shrinking /nix/store/qly6nj5bz0ylnb2rb7yhjdp728qgsc5l-libuv-1.21.0/lib/libuv.so.1.0.0
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qly6nj5bz0ylnb2rb7yhjdp728qgsc5l-libuv-1.21.0/lib
patching script interpreter paths in /nix/store/qly6nj5bz0ylnb2rb7yhjdp728qgsc5l-libuv-1.21.0
checking for references to /build in /nix/store/qly6nj5bz0ylnb2rb7yhjdp728qgsc5l-libuv-1.21.0...
/nix/store/qly6nj5bz0ylnb2rb7yhjdp728qgsc5l-libuv-1.21.0
```
