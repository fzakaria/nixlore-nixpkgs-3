From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzzFull: 1.8.8 -> 1.9.0
Date: Thu, 20 Sep 2018 19:59:24 +0000
Message-ID: <47046.c423313257@nixpkgs.nixlore.dev>
In-Reply-To: <47046@nixpkgs.nixlore.dev>
References: <47046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47046#issuecomment-423313257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47046&attempt_id=618da9ce-eb26-4f1c-bfba-a3f98e249423)

Attempted: harfbuzzFull

Partial log (click to expand)
```
/nix/store/297y5j8di6gk093d8bqgsxhxdpk0k6bw-harfbuzz-icu-1.9.0/lib/libharfbuzz-subset.0.dylib: fixing dylib
/nix/store/297y5j8di6gk093d8bqgsxhxdpk0k6bw-harfbuzz-icu-1.9.0/lib/libharfbuzz-icu.0.dylib: fixing dylib
/nix/store/297y5j8di6gk093d8bqgsxhxdpk0k6bw-harfbuzz-icu-1.9.0/lib/libharfbuzz-subset.0.dylib: fixing dylib
/nix/store/297y5j8di6gk093d8bqgsxhxdpk0k6bw-harfbuzz-icu-1.9.0/lib/libharfbuzz-icu.0.dylib: fixing dylib
/nix/store/297y5j8di6gk093d8bqgsxhxdpk0k6bw-harfbuzz-icu-1.9.0/lib/libharfbuzz-subset.0.dylib: fixing dylib
/nix/store/297y5j8di6gk093d8bqgsxhxdpk0k6bw-harfbuzz-icu-1.9.0/lib/libharfbuzz-icu.0.dylib: fixing dylib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9a5jm26qlj9wkfz7jzlbqrxk0k54j8k-harfbuzz-icu-1.9.0-dev/lib  /nix/store/c9a5jm26qlj9wkfz7jzlbqrxk0k54j8k-harfbuzz-icu-1.9.0-dev/bin
patching script interpreter paths in /nix/store/c9a5jm26qlj9wkfz7jzlbqrxk0k54j8k-harfbuzz-icu-1.9.0-dev
/nix/store/297y5j8di6gk093d8bqgsxhxdpk0k6bw-harfbuzz-icu-1.9.0
```
