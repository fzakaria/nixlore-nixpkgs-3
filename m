From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.21.0 -> 1.22.0
Date: Fri, 17 Aug 2018 07:09:04 +0000
Message-ID: <45202.c413778107@nixpkgs.nixlore.dev>
In-Reply-To: <45202@nixpkgs.nixlore.dev>
References: <45202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45202#issuecomment-413778107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45202&attempt_id=78290b66-d84d-4c14-a60c-10e93ee95a31)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/mkdir -p '/nix/store/xn228ms0icw8zsa46whg9l0bnid3pjvw-libuv-1.22.0/lib/pkgconfig'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/xn228ms0icw8zsa46whg9l0bnid3pjvw-libuv-1.22.0/lib/pkgconfig'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/mkdir -p '/nix/store/xn228ms0icw8zsa46whg9l0bnid3pjvw-libuv-1.22.0/include/uv'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/darwin.h include/uv/pthread-barrier.h '/nix/store/xn228ms0icw8zsa46whg9l0bnid3pjvw-libuv-1.22.0/include/uv'
make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.22.0.drv-0/source'
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn228ms0icw8zsa46whg9l0bnid3pjvw-libuv-1.22.0/lib
patching script interpreter paths in /nix/store/xn228ms0icw8zsa46whg9l0bnid3pjvw-libuv-1.22.0
/nix/store/xn228ms0icw8zsa46whg9l0bnid3pjvw-libuv-1.22.0
```
