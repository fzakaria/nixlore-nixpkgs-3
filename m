From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack: rename from libmsgpack
Date: Sat, 18 Aug 2018 00:17:36 +0000
Message-ID: <45284.c414017348@nixpkgs.nixlore.dev>
In-Reply-To: <45284@nixpkgs.nixlore.dev>
References: <45284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45284#issuecomment-414017348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45284&attempt_id=f9c3623f-8b91-40b2-bc4a-dfa3e565c122)

Attempted: msgpack

Partial log (click to expand)
```
-- Installing: /nix/store/nbbqbbxypi84ixdzzzr2zrgkx2f4i8d6-msgpack-2.1.5/include/msgpack/zone_decl.hpp
-- Installing: /nix/store/nbbqbbxypi84ixdzzzr2zrgkx2f4i8d6-msgpack-2.1.5/lib/pkgconfig/msgpack.pc
-- Installing: /nix/store/nbbqbbxypi84ixdzzzr2zrgkx2f4i8d6-msgpack-2.1.5/lib/cmake/msgpack/msgpack-targets.cmake
-- Installing: /nix/store/nbbqbbxypi84ixdzzzr2zrgkx2f4i8d6-msgpack-2.1.5/lib/cmake/msgpack/msgpack-targets-release.cmake
-- Installing: /nix/store/nbbqbbxypi84ixdzzzr2zrgkx2f4i8d6-msgpack-2.1.5/lib/cmake/msgpack/msgpack-config.cmake
-- Installing: /nix/store/nbbqbbxypi84ixdzzzr2zrgkx2f4i8d6-msgpack-2.1.5/lib/cmake/msgpack/msgpack-config-version.cmake
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbbqbbxypi84ixdzzzr2zrgkx2f4i8d6-msgpack-2.1.5/lib
patching script interpreter paths in /nix/store/nbbqbbxypi84ixdzzzr2zrgkx2f4i8d6-msgpack-2.1.5
```
