From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.mpack: fix hash
Date: Fri, 13 Apr 2018 19:09:43 +0000
Message-ID: <38912.c381234410@nixpkgs.nixlore.dev>
In-Reply-To: <38912@nixpkgs.nixlore.dev>
References: <38912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38912#issuecomment-381234410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38912&attempt_id=3e5983ac-1cfa-4087-abd5-f14211f828d6)

Attempted: luaPackages.mpack

Partial log (click to expand)
```
mkdir -p "/nix/store/4qhsp21y79zv8ya8v2mjsc9m478gx3yh-lua5.2-mpack-1.0.7/lib/lua/5.2"
install -Dm755 mpack.so "/nix/store/4qhsp21y79zv8ya8v2mjsc9m478gx3yh-lua5.2-mpack-1.0.7/lib/lua/5.2/mpack.so"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4qhsp21y79zv8ya8v2mjsc9m478gx3yh-lua5.2-mpack-1.0.7
shrinking /nix/store/4qhsp21y79zv8ya8v2mjsc9m478gx3yh-lua5.2-mpack-1.0.7/lib/lua/5.2/mpack.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4qhsp21y79zv8ya8v2mjsc9m478gx3yh-lua5.2-mpack-1.0.7/lib
patching script interpreter paths in /nix/store/4qhsp21y79zv8ya8v2mjsc9m478gx3yh-lua5.2-mpack-1.0.7
checking for references to /build in /nix/store/4qhsp21y79zv8ya8v2mjsc9m478gx3yh-lua5.2-mpack-1.0.7...
/nix/store/4qhsp21y79zv8ya8v2mjsc9m478gx3yh-lua5.2-mpack-1.0.7
```
