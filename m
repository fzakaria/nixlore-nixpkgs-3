From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 04 Aug 2018 10:36:18 +0000
Message-ID: <42807.c410440481@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-410440481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=6b3987e5-fcbc-490e-9279-28810adb542f)

Attempted: python2.pkgs.mxnet, python3.pkgs.mxnet, mxnet

Partial log (click to expand)
```
shrinking /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/lib/python3.6/site-packages/onnx/onnx_cpp2py_export.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/lib  /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/bin
patching script interpreter paths in /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2
checking for references to /build in /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2...
wrapping `/nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/bin/check-model'...
wrapping `/nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/bin/check-node'...
wrapping `/nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/bin/backend-test-tools'...
cannot build derivation '/nix/store/9vpx7h434cpqxmmzilylcbn3pvf3bsp6-python3.6-mxnet-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9vpx7h434cpqxmmzilylcbn3pvf3bsp6-python3.6-mxnet-1.2.0.drv', '/nix/store/dqm57xk3icj8y0xmpkzp6yv7nbk5b7km-mxnet-1.2.0.drv', '/nix/store/lv3x24d0dhkkj4rgz3znjq1pqs3rivx7-python2.7-mxnet-1.2.0.drv' failed
```
