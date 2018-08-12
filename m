From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 12 Aug 2018 13:09:34 +0000
Message-ID: <42807.c412341885@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-412341885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=24a02546-694e-4ea1-bbed-5c429a742ab5)

Attempted: python2.pkgs.onnx, python3.pkgs.onnx, python2.pkgs.graphviz, python3.pkgs.graphviz

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed onnx-1.2.2
/private/tmp/nix-build-python3.6-onnx-1.2.2.drv-0/onnx-1.2.2
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8iaj5hxcjx2gbh1nr2nkg229gdz2ms5v-python3.6-onnx-1.2.2/lib  /nix/store/8iaj5hxcjx2gbh1nr2nkg229gdz2ms5v-python3.6-onnx-1.2.2/bin
patching script interpreter paths in /nix/store/8iaj5hxcjx2gbh1nr2nkg229gdz2ms5v-python3.6-onnx-1.2.2
wrapping `/nix/store/8iaj5hxcjx2gbh1nr2nkg229gdz2ms5v-python3.6-onnx-1.2.2/bin/backend-test-tools'...
wrapping `/nix/store/8iaj5hxcjx2gbh1nr2nkg229gdz2ms5v-python3.6-onnx-1.2.2/bin/check-model'...
wrapping `/nix/store/8iaj5hxcjx2gbh1nr2nkg229gdz2ms5v-python3.6-onnx-1.2.2/bin/check-node'...
```
