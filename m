From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 08:30:20 +0000
Message-ID: <48450.c429754280@nixpkgs.nixlore.dev>
In-Reply-To: <48450@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#issuecomment-429754280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48450&attempt_id=f6a67453-0662-409f-9f9d-47f5d9a62ef8)

Attempted: pkgsCross.aarch64-multiplatform.protobuf3_6

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1
shrinking /nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1/bin/protoc
shrinking /nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1/lib/libprotoc.so.17.0.0
shrinking /nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1/lib/libprotobuf.so.17.0.0
shrinking /nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1/lib/libprotobuf-lite.so.17.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1/lib  /nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1/bin
patching script interpreter paths in /nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1
checking for references to /build in /nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1...
/nix/store/8xm0wb5zh48vlfd2bwwilqyvzk4q6f3q-protobuf-3.6.1
```
