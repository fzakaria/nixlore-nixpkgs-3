From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc, pythonPackges.grpcio, pythonPackages.grpcio-tools: update to 1.16.1
Date: Sat, 24 Nov 2018 05:29:08 +0000
Message-ID: <50672.c441345000@nixpkgs.nixlore.dev>
In-Reply-To: <50672@nixpkgs.nixlore.dev>
References: <50672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50672#issuecomment-441345000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50672&attempt_id=6ac7eefe-c58c-4bf5-bdce-8c0137f6b490)

Attempted: grpc, pythonPackages.grpcio, python3Packages.grpcio, pythonPackages.grpcio-tools, python3Packages.grpcio-tools, pythonPackages.tensorflow

The following builds were skipped because they don't evaluate on aarch64-linux: python3Packages.tensorflow

Partial log (click to expand)
```
Successfully installed grpcio-tools-1.16.1
/build/grpcio-tools-1.16.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ry731msk6pg91z8w4f00466x91nnz3fg-python2.7-grpcio-tools-1.16.1
shrinking /nix/store/ry731msk6pg91z8w4f00466x91nnz3fg-python2.7-grpcio-tools-1.16.1/lib/python2.7/site-packages/grpc_tools/_protoc_compiler.so
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ry731msk6pg91z8w4f00466x91nnz3fg-python2.7-grpcio-tools-1.16.1/lib
patching script interpreter paths in /nix/store/ry731msk6pg91z8w4f00466x91nnz3fg-python2.7-grpcio-tools-1.16.1
checking for references to /build in /nix/store/ry731msk6pg91z8w4f00466x91nnz3fg-python2.7-grpcio-tools-1.16.1...
error: build of '/nix/store/3gqx3df2phy3k6q4x36026d5n6jj1vk1-python2.7-tensorflow-1.11.0.drv', '/nix/store/9s1waiq82jhxickkalgkj7s9hj0kg4ys-python3.7-grpcio-1.16.1.drv', '/nix/store/nk79bwv061kgvkjd6jiynv75hlk344bm-python3.7-grpcio-tools-1.16.1.drv' failed
```
