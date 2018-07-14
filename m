From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 16:25:22 +0000
Message-ID: <42807.c405034029@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405034029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=dfc30ece-70fe-4317-a4c4-12c02e393266)

Attempted: python2.pkgs.onnx, python3.pkgs.onnx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/281vn49i96hsj1famhzl7a8x5cc80x0a-python2.7-onnx-1.2.2
shrinking /nix/store/281vn49i96hsj1famhzl7a8x5cc80x0a-python2.7-onnx-1.2.2/lib/python2.7/site-packages/onnx/onnx_cpp2py_export.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/281vn49i96hsj1famhzl7a8x5cc80x0a-python2.7-onnx-1.2.2/lib  /nix/store/281vn49i96hsj1famhzl7a8x5cc80x0a-python2.7-onnx-1.2.2/bin
patching script interpreter paths in /nix/store/281vn49i96hsj1famhzl7a8x5cc80x0a-python2.7-onnx-1.2.2
checking for references to /build in /nix/store/281vn49i96hsj1famhzl7a8x5cc80x0a-python2.7-onnx-1.2.2...
wrapping `/nix/store/281vn49i96hsj1famhzl7a8x5cc80x0a-python2.7-onnx-1.2.2/bin/check-model'...
wrapping `/nix/store/281vn49i96hsj1famhzl7a8x5cc80x0a-python2.7-onnx-1.2.2/bin/backend-test-tools'...
wrapping `/nix/store/281vn49i96hsj1famhzl7a8x5cc80x0a-python2.7-onnx-1.2.2/bin/check-node'...
error: build of '/nix/store/rxjlrxfyisxwaz1rsv0svl563z5fy5d9-python3.6-onnx-1.2.2.drv' failed
```
