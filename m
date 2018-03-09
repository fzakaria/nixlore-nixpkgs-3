From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.24.0 -> 1.31.0
Date: Fri, 09 Mar 2018 16:06:53 +0000
Message-ID: <36625.c371856657@nixpkgs.nixlore.dev>
In-Reply-To: <36625@nixpkgs.nixlore.dev>
References: <36625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36625#issuecomment-371856657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36625&attempt_id=2daf2d98-4300-4cee-8ad1-eaea202681b8)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5nbwcq8akffdx5la5xky6icf483w31rj-nghttp2-1.31.0-dev/lib
patching script interpreter paths in /nix/store/5nbwcq8akffdx5la5xky6icf483w31rj-nghttp2-1.31.0-dev
checking for references to /build in /nix/store/5nbwcq8akffdx5la5xky6icf483w31rj-nghttp2-1.31.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/s5j39m9nvn4d3bn7fy4vin82kmx4kwsc-nghttp2-1.31.0-lib
shrinking /nix/store/s5j39m9nvn4d3bn7fy4vin82kmx4kwsc-nghttp2-1.31.0-lib/lib/libnghttp2.so.14.16.0
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s5j39m9nvn4d3bn7fy4vin82kmx4kwsc-nghttp2-1.31.0-lib/lib
patching script interpreter paths in /nix/store/s5j39m9nvn4d3bn7fy4vin82kmx4kwsc-nghttp2-1.31.0-lib
checking for references to /build in /nix/store/s5j39m9nvn4d3bn7fy4vin82kmx4kwsc-nghttp2-1.31.0-lib...
/nix/store/wh8sz2gvp8i88lznwasfbqprnm3rscpx-nghttp2-1.31.0-bin
```
