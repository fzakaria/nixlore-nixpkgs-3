From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 09:30:42 +0000
Message-ID: <48450.c429773527@nixpkgs.nixlore.dev>
In-Reply-To: <48450@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#issuecomment-429773527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48450&attempt_id=1be401ab-72d4-46a4-b4bb-0793f9b544e8)

Attempted: pkgsCross.aarch64-multiplatform.protobuf3_6

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu
shrinking /nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu/lib/libprotobuf-lite.so.17.0.0
shrinking /nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu/lib/libprotoc.so.17.0.0
shrinking /nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu/lib/libprotobuf.so.17.0.0
shrinking /nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu/bin/protoc
aarch64-unknown-linux-gnu-strip is /nix/store/l7qxjg8gclh4qm2k691abvhsah79pym7-aarch64-unknown-linux-gnu-binutils-2.30/bin/aarch64-unknown-linux-gnu-strip
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S) in /nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu/lib  /nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu/bin
patching script interpreter paths in /nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu
checking for references to /build in /nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu...
/nix/store/fcdpbilhqv2ds41xkh87sw0gfcwmiv2h-protobuf-3.6.1-aarch64-unknown-linux-gnu
```
