From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Thu, 05 Jul 2018 18:49:00 +0000
Message-ID: <43040.c402818195@nixpkgs.nixlore.dev>
In-Reply-To: <43040@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#issuecomment-402818195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43040&attempt_id=f16d30b3-4f24-473c-822e-55c3e9c9c1e3)

Attempted: libuv

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.security_tool

Partial log (click to expand)
```
 /nix/store/lqnf05qdjshwijs9dr3klzk31y4qkj2g-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/82piicdlx5lgxibhqs2djd2awv3iq7wy-libuv-1.21.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/82piicdlx5lgxibhqs2djd2awv3iq7wy-libuv-1.21.0
shrinking /nix/store/82piicdlx5lgxibhqs2djd2awv3iq7wy-libuv-1.21.0/lib/libuv.so.1.0.0
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/82piicdlx5lgxibhqs2djd2awv3iq7wy-libuv-1.21.0/lib
patching script interpreter paths in /nix/store/82piicdlx5lgxibhqs2djd2awv3iq7wy-libuv-1.21.0
checking for references to /build in /nix/store/82piicdlx5lgxibhqs2djd2awv3iq7wy-libuv-1.21.0...
/nix/store/82piicdlx5lgxibhqs2djd2awv3iq7wy-libuv-1.21.0
```
