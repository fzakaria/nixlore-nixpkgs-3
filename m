From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas: 3.7.1 -> 3.8.0
Date: Mon, 26 Feb 2018 02:01:19 +0000
Message-ID: <35560.c368369102@nixpkgs.nixlore.dev>
In-Reply-To: <35560@nixpkgs.nixlore.dev>
References: <35560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35560#issuecomment-368369102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35560&attempt_id=ff909a54-60bc-464f-81b5-324e8b745d69)

Partial log (click to expand)
```
ranlib libblas.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6j28cb5b114fxj7x7wpwv8mdbiqxq1fj-blas-3.8.0
shrinking /nix/store/6j28cb5b114fxj7x7wpwv8mdbiqxq1fj-blas-3.8.0/lib/libblas.so.3.8.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6j28cb5b114fxj7x7wpwv8mdbiqxq1fj-blas-3.8.0/lib 
patching script interpreter paths in /nix/store/6j28cb5b114fxj7x7wpwv8mdbiqxq1fj-blas-3.8.0
checking for references to /tmp/nix-build-blas-3.8.0.drv-0 in /nix/store/6j28cb5b114fxj7x7wpwv8mdbiqxq1fj-blas-3.8.0...
/nix/store/6j28cb5b114fxj7x7wpwv8mdbiqxq1fj-blas-3.8.0
```
