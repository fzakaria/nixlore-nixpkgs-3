From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 12 Aug 2018 13:10:31 +0000
Message-ID: <42807.c412341929@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-412341929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=e1eb244a-2cc4-4594-af66-f0df7c6dce95)

Attempted: python2.pkgs.onnx, python3.pkgs.onnx, python2.pkgs.graphviz, python3.pkgs.graphviz

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5b32b8i5ajxzg4374m216isdf4n4v3nh-python3.6-onnx-1.2.2/lib  /nix/store/5b32b8i5ajxzg4374m216isdf4n4v3nh-python3.6-onnx-1.2.2/bin
patching script interpreter paths in /nix/store/5b32b8i5ajxzg4374m216isdf4n4v3nh-python3.6-onnx-1.2.2
checking for references to /build in /nix/store/5b32b8i5ajxzg4374m216isdf4n4v3nh-python3.6-onnx-1.2.2...
wrapping `/nix/store/5b32b8i5ajxzg4374m216isdf4n4v3nh-python3.6-onnx-1.2.2/bin/check-node'...
wrapping `/nix/store/5b32b8i5ajxzg4374m216isdf4n4v3nh-python3.6-onnx-1.2.2/bin/check-model'...
wrapping `/nix/store/5b32b8i5ajxzg4374m216isdf4n4v3nh-python3.6-onnx-1.2.2/bin/backend-test-tools'...
/nix/store/zb9m4w5fy3vdns8wdzgy0whdbw28m8rz-python2.7-onnx-1.2.2
/nix/store/5b32b8i5ajxzg4374m216isdf4n4v3nh-python3.6-onnx-1.2.2
/nix/store/b60r1r165mf08smvcfqx7ydvf6jjyyfv-python2.7-graphviz-0.8.1
/nix/store/0xr8j9mdlf9bhkl21f2jvg5dkq567is9-python3.6-graphviz-0.8.1
```
