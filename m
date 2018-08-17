From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmsgpack: 2.1.5 -> 3.0.1
Date: Fri, 17 Aug 2018 23:54:44 +0000
Message-ID: <45283.c414014992@nixpkgs.nixlore.dev>
In-Reply-To: <45283@nixpkgs.nixlore.dev>
References: <45283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45283#issuecomment-414014992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45283&attempt_id=d67c2c60-6d89-4a6a-9848-9e5a9f09e74c)

Attempted: libmsgpack

Partial log (click to expand)
```
-- Installing: /nix/store/0ml48048vsjvcpn6jpyhs913g1zas7kv-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-targets-release.cmake
-- Installing: /nix/store/0ml48048vsjvcpn6jpyhs913g1zas7kv-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-config.cmake
-- Installing: /nix/store/0ml48048vsjvcpn6jpyhs913g1zas7kv-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0ml48048vsjvcpn6jpyhs913g1zas7kv-libmsgpack-3.0.1
shrinking /nix/store/0ml48048vsjvcpn6jpyhs913g1zas7kv-libmsgpack-3.0.1/lib/libmsgpackc.so.2.0.0
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ml48048vsjvcpn6jpyhs913g1zas7kv-libmsgpack-3.0.1/lib
patching script interpreter paths in /nix/store/0ml48048vsjvcpn6jpyhs913g1zas7kv-libmsgpack-3.0.1
checking for references to /build in /nix/store/0ml48048vsjvcpn6jpyhs913g1zas7kv-libmsgpack-3.0.1...
```
