From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 12:21:10 +0000
Message-ID: <48450.c429831386@nixpkgs.nixlore.dev>
In-Reply-To: <48450@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#issuecomment-429831386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48450&attempt_id=0c2fca56-0643-4dae-bb54-5cd8d57ffdaa)

Attempted: pkgsCross.aarch64-multiplatform.protobuf3_6

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1
shrinking /nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1/bin/protoc
shrinking /nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1/lib/libprotoc.so.17.0.0
shrinking /nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1/lib/libprotobuf.so.17.0.0
shrinking /nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1/lib/libprotobuf-lite.so.17.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1/lib  /nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1/bin
patching script interpreter paths in /nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1
checking for references to /build in /nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1...
/nix/store/8s1rh9c02h3727v0y9y6lnha60pbzwqa-protobuf-3.6.1
```
