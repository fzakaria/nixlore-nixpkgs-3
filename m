From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Mon, 30 Jul 2018 17:25:06 +0000
Message-ID: <42807.c408943845@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-408943845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=d672abde-6c1e-43cb-9982-19e55f6c95d3)

Attempted: python2.pkgs.onnx, python3.pkgs.onnx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2
shrinking /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/lib/python3.6/site-packages/onnx/onnx_cpp2py_export.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/lib  /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/bin
patching script interpreter paths in /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2
checking for references to /build in /nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2...
wrapping `/nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/bin/check-node'...
wrapping `/nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/bin/backend-test-tools'...
wrapping `/nix/store/xawyaxb1977andwcvq0dg41s7266kb84-python3.6-onnx-1.2.2/bin/check-model'...
```
