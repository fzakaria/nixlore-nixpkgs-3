From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.24.0 -> 1.31.0
Date: Fri, 09 Mar 2018 10:48:50 +0000
Message-ID: <36625.c371779466@nixpkgs.nixlore.dev>
In-Reply-To: <36625@nixpkgs.nixlore.dev>
References: <36625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36625#issuecomment-371779466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36625&attempt_id=bf509ee2-bd8b-4ead-a235-671be1a71de4)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/74vn3y0dxaxdfa0410bwg50a5ygvcvb4-nghttp2-1.31.0-dev/lib 
patching script interpreter paths in /nix/store/74vn3y0dxaxdfa0410bwg50a5ygvcvb4-nghttp2-1.31.0-dev
checking for references to /tmp/nix-build-nghttp2-1.31.0.drv-0 in /nix/store/74vn3y0dxaxdfa0410bwg50a5ygvcvb4-nghttp2-1.31.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/zbf805da99d9g8jcdijq7x9ybrfjh5m9-nghttp2-1.31.0-lib
shrinking /nix/store/zbf805da99d9g8jcdijq7x9ybrfjh5m9-nghttp2-1.31.0-lib/lib/libnghttp2.so.14.16.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbf805da99d9g8jcdijq7x9ybrfjh5m9-nghttp2-1.31.0-lib/lib 
patching script interpreter paths in /nix/store/zbf805da99d9g8jcdijq7x9ybrfjh5m9-nghttp2-1.31.0-lib
checking for references to /tmp/nix-build-nghttp2-1.31.0.drv-0 in /nix/store/zbf805da99d9g8jcdijq7x9ybrfjh5m9-nghttp2-1.31.0-lib...
/nix/store/zp6sba54dbrakfvxysg4vh4dfki7gf25-nghttp2-1.31.0-bin
```
