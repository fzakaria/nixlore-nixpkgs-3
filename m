From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Mon, 30 Jul 2018 17:25:32 +0000
Message-ID: <42807.c408943976@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-408943976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=c03fd1b6-5170-4959-b49e-d69a985ddad9)

Attempted: python2.pkgs.onnx, python3.pkgs.onnx

Partial log (click to expand)
```
shrinking /nix/store/czbv49ladw0xjjfzw2rj8jy1rib93ql7-python3.6-onnx-1.2.2/lib/python3.6/site-packages/onnx/onnx_cpp2py_export.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/czbv49ladw0xjjfzw2rj8jy1rib93ql7-python3.6-onnx-1.2.2/lib  /nix/store/czbv49ladw0xjjfzw2rj8jy1rib93ql7-python3.6-onnx-1.2.2/bin
patching script interpreter paths in /nix/store/czbv49ladw0xjjfzw2rj8jy1rib93ql7-python3.6-onnx-1.2.2
checking for references to /build in /nix/store/czbv49ladw0xjjfzw2rj8jy1rib93ql7-python3.6-onnx-1.2.2...
wrapping `/nix/store/czbv49ladw0xjjfzw2rj8jy1rib93ql7-python3.6-onnx-1.2.2/bin/check-node'...
wrapping `/nix/store/czbv49ladw0xjjfzw2rj8jy1rib93ql7-python3.6-onnx-1.2.2/bin/check-model'...
wrapping `/nix/store/czbv49ladw0xjjfzw2rj8jy1rib93ql7-python3.6-onnx-1.2.2/bin/backend-test-tools'...
/nix/store/g0arsrjl58lcy5xd5ah1ifbxrsv8fhxg-python2.7-onnx-1.2.2
/nix/store/czbv49ladw0xjjfzw2rj8jy1rib93ql7-python3.6-onnx-1.2.2
```
