From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.3 -> 1.21.0
Date: Wed, 04 Jul 2018 05:26:28 +0000
Message-ID: <42986.c402366967@nixpkgs.nixlore.dev>
In-Reply-To: <42986@nixpkgs.nixlore.dev>
References: <42986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42986#issuecomment-402366967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42986&attempt_id=f63972c9-dd2e-4bb2-89f1-694b21fe5a7a)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/95msjm8zq3ahka1i7jcllk6kzqa2xxzp-libuv-1.21.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/95msjm8zq3ahka1i7jcllk6kzqa2xxzp-libuv-1.21.0
shrinking /nix/store/95msjm8zq3ahka1i7jcllk6kzqa2xxzp-libuv-1.21.0/lib/libuv.so.1.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/95msjm8zq3ahka1i7jcllk6kzqa2xxzp-libuv-1.21.0/lib
patching script interpreter paths in /nix/store/95msjm8zq3ahka1i7jcllk6kzqa2xxzp-libuv-1.21.0
checking for references to /build in /nix/store/95msjm8zq3ahka1i7jcllk6kzqa2xxzp-libuv-1.21.0...
/nix/store/95msjm8zq3ahka1i7jcllk6kzqa2xxzp-libuv-1.21.0
```
