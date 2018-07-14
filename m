From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 16:25:11 +0000
Message-ID: <42807.c405034013@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405034013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=acd01c37-e5a2-4ddc-bb4e-38692345b52f)

Attempted: python2.pkgs.onnx, python3.pkgs.onnx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cpbhy7hg1p7g6vinrrjkqxalvaa8cpav-python2.7-onnx-1.2.2
shrinking /nix/store/cpbhy7hg1p7g6vinrrjkqxalvaa8cpav-python2.7-onnx-1.2.2/lib/python2.7/site-packages/onnx/onnx_cpp2py_export.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cpbhy7hg1p7g6vinrrjkqxalvaa8cpav-python2.7-onnx-1.2.2/lib  /nix/store/cpbhy7hg1p7g6vinrrjkqxalvaa8cpav-python2.7-onnx-1.2.2/bin
patching script interpreter paths in /nix/store/cpbhy7hg1p7g6vinrrjkqxalvaa8cpav-python2.7-onnx-1.2.2
checking for references to /build in /nix/store/cpbhy7hg1p7g6vinrrjkqxalvaa8cpav-python2.7-onnx-1.2.2...
wrapping `/nix/store/cpbhy7hg1p7g6vinrrjkqxalvaa8cpav-python2.7-onnx-1.2.2/bin/check-node'...
wrapping `/nix/store/cpbhy7hg1p7g6vinrrjkqxalvaa8cpav-python2.7-onnx-1.2.2/bin/backend-test-tools'...
wrapping `/nix/store/cpbhy7hg1p7g6vinrrjkqxalvaa8cpav-python2.7-onnx-1.2.2/bin/check-model'...
error: build of '/nix/store/wlkxxnjbm84ab8mp563adqbgwbgwxh9h-python3.6-onnx-1.2.2.drv' failed
```
