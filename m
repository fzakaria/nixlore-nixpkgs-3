From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.7.6 -> 1.8.0
Date: Fri, 08 Jun 2018 16:03:17 +0000
Message-ID: <41706.c395808044@nixpkgs.nixlore.dev>
In-Reply-To: <41706@nixpkgs.nixlore.dev>
References: <41706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41706#issuecomment-395808044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41706&attempt_id=27b2a499-bdb4-4503-a1a9-10c384db0535)

Attempted: harfbuzz

Partial log (click to expand)
```
Moving /nix/store/zz7i1p350kc42jl7abycw454d678c1pp-harfbuzz-1.8.0/lib/cmake to /nix/store/zn0dx33awhg4kb1iqm2hfj7dfdgpsf6d-harfbuzz-1.8.0-dev/lib/cmake
rmdir: failed to remove '/nix/store/zz7i1p350kc42jl7abycw454d678c1pp-harfbuzz-1.8.0/lib': Directory not empty
Patching '/nix/store/zn0dx33awhg4kb1iqm2hfj7dfdgpsf6d-harfbuzz-1.8.0-dev/lib/pkgconfig/harfbuzz-subset.pc' includedir to output /nix/store/zn0dx33awhg4kb1iqm2hfj7dfdgpsf6d-harfbuzz-1.8.0-dev
Patching '/nix/store/zn0dx33awhg4kb1iqm2hfj7dfdgpsf6d-harfbuzz-1.8.0-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/zn0dx33awhg4kb1iqm2hfj7dfdgpsf6d-harfbuzz-1.8.0-dev
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zz7i1p350kc42jl7abycw454d678c1pp-harfbuzz-1.8.0/lib
patching script interpreter paths in /nix/store/zz7i1p350kc42jl7abycw454d678c1pp-harfbuzz-1.8.0
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zn0dx33awhg4kb1iqm2hfj7dfdgpsf6d-harfbuzz-1.8.0-dev/lib  /nix/store/zn0dx33awhg4kb1iqm2hfj7dfdgpsf6d-harfbuzz-1.8.0-dev/bin
patching script interpreter paths in /nix/store/zn0dx33awhg4kb1iqm2hfj7dfdgpsf6d-harfbuzz-1.8.0-dev
```
