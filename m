From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 04 Aug 2018 09:36:16 +0000
Message-ID: <42807.c410437035@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-410437035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=9979fc38-6d15-49c7-ba37-4e8417a6a355)

Attempted: python2.pkgs.mxnet, python3.pkgs.mxnet, mxnet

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
cannot build derivation '/nix/store/n846ibk52m9ba8ja4jb1yzd2aiqbxxrn-python3.6-mxnet-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hz60zymk99chkrvc9hh4jrlrc9y2sabq-mxnet-1.2.0.drv', '/nix/store/n846ibk52m9ba8ja4jb1yzd2aiqbxxrn-python3.6-mxnet-1.2.0.drv', '/nix/store/w3b020q58vnxzmxadm5hmkkcrn2vj0cr-python2.7-mxnet-1.2.0.drv' failed
```
