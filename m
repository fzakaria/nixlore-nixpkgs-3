From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 12 Aug 2018 15:07:24 +0000
Message-ID: <42807.c412349077@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-412349077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=8ec29692-867f-4c21-80cd-1eb35109f60a)

Attempted: python2.pkgs.mxnet, python3.pkgs.mxnet

Partial log (click to expand)
```
shrinking /nix/store/rd8brnby987smf4282mr1cpzlxi4z470-python3.6-onnx-1.2.2/lib/python3.6/site-packages/onnx/onnx_cpp2py_export.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rd8brnby987smf4282mr1cpzlxi4z470-python3.6-onnx-1.2.2/lib  /nix/store/rd8brnby987smf4282mr1cpzlxi4z470-python3.6-onnx-1.2.2/bin
patching script interpreter paths in /nix/store/rd8brnby987smf4282mr1cpzlxi4z470-python3.6-onnx-1.2.2
checking for references to /build in /nix/store/rd8brnby987smf4282mr1cpzlxi4z470-python3.6-onnx-1.2.2...
wrapping `/nix/store/rd8brnby987smf4282mr1cpzlxi4z470-python3.6-onnx-1.2.2/bin/check-node'...
wrapping `/nix/store/rd8brnby987smf4282mr1cpzlxi4z470-python3.6-onnx-1.2.2/bin/backend-test-tools'...
wrapping `/nix/store/rd8brnby987smf4282mr1cpzlxi4z470-python3.6-onnx-1.2.2/bin/check-model'...
cannot build derivation '/nix/store/0lzbgf606ylip7zhk17vrbv6bib82yhf-python3.6-mxnet-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0lzbgf606ylip7zhk17vrbv6bib82yhf-python3.6-mxnet-1.2.0.drv', '/nix/store/a650bizy0828wv4b7nk6v0nlrrmjjinf-python2.7-mxnet-1.2.0.drv' failed
```
