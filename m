From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boost fiber fix #47537
Date: Mon, 01 Oct 2018 20:36:52 +0000
Message-ID: <47540.c426053804@nixpkgs.nixlore.dev>
In-Reply-To: <47540@nixpkgs.nixlore.dev>
References: <47540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47540#issuecomment-426053804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47540&attempt_id=e3e965be-bc62-4a79-a052-3e6641c3dc9b)

Attempted: boost

Partial log (click to expand)
```
shrinking /nix/store/f1b4cmb9qdypkj0j5gxai3lpa8znd93p-boost-1.67_0/lib/libboost_atomic.so.1.67.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1b4cmb9qdypkj0j5gxai3lpa8znd93p-boost-1.67_0/lib
patching script interpreter paths in /nix/store/f1b4cmb9qdypkj0j5gxai3lpa8znd93p-boost-1.67_0
checking for references to /build in /nix/store/f1b4cmb9qdypkj0j5gxai3lpa8znd93p-boost-1.67_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/d64vw3ij6cwmlzgcz1h01djq6ka0yy2r-boost-1.67_0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d64vw3ij6cwmlzgcz1h01djq6ka0yy2r-boost-1.67_0-dev
checking for references to /build in /nix/store/d64vw3ij6cwmlzgcz1h01djq6ka0yy2r-boost-1.67_0-dev...
/nix/store/f1b4cmb9qdypkj0j5gxai3lpa8znd93p-boost-1.67_0
```
