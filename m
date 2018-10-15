From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 12:27:30 +0000
Message-ID: <48450.c429833475@nixpkgs.nixlore.dev>
In-Reply-To: <48450@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#issuecomment-429833475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48450&attempt_id=ed2021e1-fa8f-4351-81e2-d8edf95e3e3b)

Attempted: pkgsCross.aarch64-multiplatform.protobuf3_6

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu
shrinking /nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu/bin/protoc
shrinking /nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu/lib/libprotobuf-lite.so.17.0.0
shrinking /nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu/lib/libprotobuf.so.17.0.0
shrinking /nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu/lib/libprotoc.so.17.0.0
aarch64-unknown-linux-gnu-strip is /nix/store/l7qxjg8gclh4qm2k691abvhsah79pym7-aarch64-unknown-linux-gnu-binutils-2.30/bin/aarch64-unknown-linux-gnu-strip
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S) in /nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu/lib  /nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu/bin
patching script interpreter paths in /nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu
checking for references to /build in /nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu...
/nix/store/faxai1ak2vi8fli5561gsljiy3nn0mgw-protobuf-3.6.1-aarch64-unknown-linux-gnu
```
