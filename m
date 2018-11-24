From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc, pythonPackges.grpcio, pythonPackages.grpcio-tools: update to 1.16.1
Date: Sat, 24 Nov 2018 05:36:45 +0000
Message-ID: <50672.c441345252@nixpkgs.nixlore.dev>
In-Reply-To: <50672@nixpkgs.nixlore.dev>
References: <50672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50672#issuecomment-441345252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50672&attempt_id=48b22e70-8b5a-469e-b361-477ca5534a9c)

Attempted: grpc, pythonPackages.grpcio, python3Packages.grpcio, pythonPackages.grpcio-tools, python3Packages.grpcio-tools, pythonPackages.tensorflow

The following builds were skipped because they don't evaluate on x86_64-linux: python3Packages.tensorflow

Partial log (click to expand)
```
Successfully installed grpcio-tools-1.16.1
/build/grpcio-tools-1.16.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/caf1n3l6w5l12cv9dlab4gwfpxh02xbb-python2.7-grpcio-tools-1.16.1
shrinking /nix/store/caf1n3l6w5l12cv9dlab4gwfpxh02xbb-python2.7-grpcio-tools-1.16.1/lib/python2.7/site-packages/grpc_tools/_protoc_compiler.so
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/caf1n3l6w5l12cv9dlab4gwfpxh02xbb-python2.7-grpcio-tools-1.16.1/lib
patching script interpreter paths in /nix/store/caf1n3l6w5l12cv9dlab4gwfpxh02xbb-python2.7-grpcio-tools-1.16.1
checking for references to /build in /nix/store/caf1n3l6w5l12cv9dlab4gwfpxh02xbb-python2.7-grpcio-tools-1.16.1...
error: build of '/nix/store/06iyc3l81dkhvzv02c3z3zz38l9bdajp-python3.7-grpcio-1.16.1.drv', '/nix/store/f18xvzxgidbnpc8v6xqy3kl9263r5xya-python3.7-grpcio-tools-1.16.1.drv' failed
```
