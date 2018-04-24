From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 0.6.1 -> 1.0.0
Date: Tue, 24 Apr 2018 20:11:05 +0000
Message-ID: <39429.c384063784@nixpkgs.nixlore.dev>
In-Reply-To: <39429@nixpkgs.nixlore.dev>
References: <39429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39429#issuecomment-384063784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39429&attempt_id=de168252-7302-45ef-b3a8-4055f3cbb0d1)

Attempted: libwebp

Partial log (click to expand)
```
shrinking /nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0/lib/libwebpdemux.so.2.0.4
shrinking /nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0/lib/libwebpmux.so.3.0.2
shrinking /nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0/lib/libwebpdecoder.so.3.0.2
shrinking /nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0/lib/libwebp.so.7.0.2
gzipping man pages under /nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0/lib  /nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0/bin
patching script interpreter paths in /nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0
checking for references to /build in /nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0...
/nix/store/bvw3g9rhw3yjsy9shpvwvkd5k3akdyjr-libwebp-1.0.0
```
