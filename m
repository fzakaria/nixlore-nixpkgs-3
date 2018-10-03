From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.0 -> 1.23.1
Date: Wed, 03 Oct 2018 14:55:48 +0000
Message-ID: <47763.c426668355@nixpkgs.nixlore.dev>
In-Reply-To: <47763@nixpkgs.nixlore.dev>
References: <47763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47763#issuecomment-426668355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47763&attempt_id=f57edae9-8aa1-4c8e-b8d4-d57de013f835)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/mkdir -p '/nix/store/fndqziif1gnar43vx7mkcksvdx93nv8p-libuv-1.23.1/lib/pkgconfig'
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 libuv.pc '/nix/store/fndqziif1gnar43vx7mkcksvdx93nv8p-libuv-1.23.1/lib/pkgconfig'
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/mkdir -p '/nix/store/fndqziif1gnar43vx7mkcksvdx93nv8p-libuv-1.23.1/include/uv'
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/darwin.h include/uv/pthread-barrier.h '/nix/store/fndqziif1gnar43vx7mkcksvdx93nv8p-libuv-1.23.1/include/uv'
make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.23.1.drv-0/source'
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fndqziif1gnar43vx7mkcksvdx93nv8p-libuv-1.23.1/lib
patching script interpreter paths in /nix/store/fndqziif1gnar43vx7mkcksvdx93nv8p-libuv-1.23.1
/nix/store/fndqziif1gnar43vx7mkcksvdx93nv8p-libuv-1.23.1
```
