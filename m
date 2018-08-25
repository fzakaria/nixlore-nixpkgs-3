From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 25 Aug 2018 21:21:46 +0000
Message-ID: <42807.c415997345@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-415997345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=1f7a002b-566b-4b1f-b17d-eb121d55fc86)

Attempted: python2.pkgs.mxnet, python3.pkgs.mxnet

Partial log (click to expand)
```
shrinking /nix/store/6y65h640bn1smcrn5i7z2z4n4l2ryfc6-python3.6-onnx-1.2.2/lib/python3.6/site-packages/onnx/onnx_cpp2py_export.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6y65h640bn1smcrn5i7z2z4n4l2ryfc6-python3.6-onnx-1.2.2/lib  /nix/store/6y65h640bn1smcrn5i7z2z4n4l2ryfc6-python3.6-onnx-1.2.2/bin
patching script interpreter paths in /nix/store/6y65h640bn1smcrn5i7z2z4n4l2ryfc6-python3.6-onnx-1.2.2
checking for references to /build in /nix/store/6y65h640bn1smcrn5i7z2z4n4l2ryfc6-python3.6-onnx-1.2.2...
wrapping `/nix/store/6y65h640bn1smcrn5i7z2z4n4l2ryfc6-python3.6-onnx-1.2.2/bin/check-node'...
wrapping `/nix/store/6y65h640bn1smcrn5i7z2z4n4l2ryfc6-python3.6-onnx-1.2.2/bin/backend-test-tools'...
wrapping `/nix/store/6y65h640bn1smcrn5i7z2z4n4l2ryfc6-python3.6-onnx-1.2.2/bin/check-model'...
cannot build derivation '/nix/store/5ww6ddajb9n6dygqs5wyjm7cbyhs147y-python3.6-mxnet-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5ww6ddajb9n6dygqs5wyjm7cbyhs147y-python3.6-mxnet-1.2.0.drv', '/nix/store/7cb0736icrjmsrh1m94g5q44fgnfydi8-python2.7-mxnet-1.2.0.drv' failed
```
