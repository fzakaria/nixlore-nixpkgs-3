From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Tue, 28 Aug 2018 15:34:13 +0000
Message-ID: <45709.c416632940@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-416632940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=82205398-827b-425b-9274-ec617be970b3)

Attempted: python3.pkgs.tensorflow

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.tensorflow

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1/lib  /nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1/bin
patching script interpreter paths in /nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1
/nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1/lib/python3.6/site-packages/tensorflow/aux-bin/tflite_convert: interpreter directive changed from "/usr/bin/env python" to "/nix/store/dlswl7xjvh3bsfydygqzi2n0f82p5d9p-python3-3.6.6/bin/python"
wrapping `/nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1/bin/toco_from_protos'...
wrapping `/nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1/bin/freeze_graph'...
wrapping `/nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1/bin/tflite_convert'...
wrapping `/nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1/bin/saved_model_cli'...
wrapping `/nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1/bin/toco'...
/nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1
```
