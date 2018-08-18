From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack: rename from libmsgpack
Date: Sat, 18 Aug 2018 23:33:33 +0000
Message-ID: <45284.c414092657@nixpkgs.nixlore.dev>
In-Reply-To: <45284@nixpkgs.nixlore.dev>
References: <45284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45284#issuecomment-414092657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45284&attempt_id=1548d126-4522-4ad6-839c-2adf4397f64e)

Attempted: msgpack

Partial log (click to expand)
```
-- Installing: /nix/store/g2iiispa2jvxriis72i2rg0i84c64x1a-msgpack-3.0.1/include/msgpack/zone_decl.hpp
-- Installing: /nix/store/g2iiispa2jvxriis72i2rg0i84c64x1a-msgpack-3.0.1/lib/pkgconfig/msgpack.pc
-- Installing: /nix/store/g2iiispa2jvxriis72i2rg0i84c64x1a-msgpack-3.0.1/lib/cmake/msgpack/msgpack-targets.cmake
-- Installing: /nix/store/g2iiispa2jvxriis72i2rg0i84c64x1a-msgpack-3.0.1/lib/cmake/msgpack/msgpack-targets-release.cmake
-- Installing: /nix/store/g2iiispa2jvxriis72i2rg0i84c64x1a-msgpack-3.0.1/lib/cmake/msgpack/msgpack-config.cmake
-- Installing: /nix/store/g2iiispa2jvxriis72i2rg0i84c64x1a-msgpack-3.0.1/lib/cmake/msgpack/msgpack-config-version.cmake
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2iiispa2jvxriis72i2rg0i84c64x1a-msgpack-3.0.1/lib
patching script interpreter paths in /nix/store/g2iiispa2jvxriis72i2rg0i84c64x1a-msgpack-3.0.1
```
