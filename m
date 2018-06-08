From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.7.6 -> 1.8.0
Date: Fri, 08 Jun 2018 17:28:54 +0000
Message-ID: <41706.c395831259@nixpkgs.nixlore.dev>
In-Reply-To: <41706@nixpkgs.nixlore.dev>
References: <41706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41706#issuecomment-395831259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41706&attempt_id=e1e42ed2-410d-4b54-abeb-aafd152d95f7)

Attempted: harfbuzz

Partial log (click to expand)
```
Moving /nix/store/d6l53k57kid4ahidsqjrv565f2a5hlxp-harfbuzz-1.8.0/lib/cmake to /nix/store/qfzbyf125ghc932sfy1ix56yd61h7zpd-harfbuzz-1.8.0-dev/lib/cmake
rmdir: failed to remove '/nix/store/d6l53k57kid4ahidsqjrv565f2a5hlxp-harfbuzz-1.8.0/lib': Directory not empty
Patching '/nix/store/qfzbyf125ghc932sfy1ix56yd61h7zpd-harfbuzz-1.8.0-dev/lib/pkgconfig/harfbuzz-subset.pc' includedir to output /nix/store/qfzbyf125ghc932sfy1ix56yd61h7zpd-harfbuzz-1.8.0-dev
Patching '/nix/store/qfzbyf125ghc932sfy1ix56yd61h7zpd-harfbuzz-1.8.0-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/qfzbyf125ghc932sfy1ix56yd61h7zpd-harfbuzz-1.8.0-dev
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d6l53k57kid4ahidsqjrv565f2a5hlxp-harfbuzz-1.8.0/lib
patching script interpreter paths in /nix/store/d6l53k57kid4ahidsqjrv565f2a5hlxp-harfbuzz-1.8.0
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfzbyf125ghc932sfy1ix56yd61h7zpd-harfbuzz-1.8.0-dev/lib  /nix/store/qfzbyf125ghc932sfy1ix56yd61h7zpd-harfbuzz-1.8.0-dev/bin
patching script interpreter paths in /nix/store/qfzbyf125ghc932sfy1ix56yd61h7zpd-harfbuzz-1.8.0-dev
```
