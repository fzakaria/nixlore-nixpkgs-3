From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbson: 1.9.3 -> 1.9.4
Date: Wed, 11 Apr 2018 04:36:48 +0000
Message-ID: <38719.c380324496@nixpkgs.nixlore.dev>
In-Reply-To: <38719@nixpkgs.nixlore.dev>
References: <38719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38719#issuecomment-380324496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38719&attempt_id=ec5114d4-fee6-4997-9636-7408cfa654a4)

Attempted: libbson

Partial log (click to expand)
```
-- Installing: /nix/store/120cz3gc3s0hasql1p3zc3sgjzvn4753-libbson-1.9.4/lib/cmake/libbson-static-1.0/libbson-static-1.0-config.cmake
-- Installing: /nix/store/120cz3gc3s0hasql1p3zc3sgjzvn4753-libbson-1.9.4/lib/cmake/libbson-static-1.0/libbson-static-1.0-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/120cz3gc3s0hasql1p3zc3sgjzvn4753-libbson-1.9.4
shrinking /nix/store/120cz3gc3s0hasql1p3zc3sgjzvn4753-libbson-1.9.4/lib/libbson-1.0.so.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/120cz3gc3s0hasql1p3zc3sgjzvn4753-libbson-1.9.4/lib
patching script interpreter paths in /nix/store/120cz3gc3s0hasql1p3zc3sgjzvn4753-libbson-1.9.4
checking for references to /build in /nix/store/120cz3gc3s0hasql1p3zc3sgjzvn4753-libbson-1.9.4...
/nix/store/120cz3gc3s0hasql1p3zc3sgjzvn4753-libbson-1.9.4
```
