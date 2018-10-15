From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Mon, 15 Oct 2018 12:49:07 +0000
Message-ID: <45709.c429840165@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-429840165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=500ce6f2-e9f3-4385-8bef-b74259b600ce)

Attempted: python3.pkgs.tensorflow, python2.pkgs.tensorflow

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/6ckfdl9l0vny7mnsq6my57dp0i0pkclr-python3.6-tensorflow-1.11.0
/nix/store/6ckfdl9l0vny7mnsq6my57dp0i0pkclr-python3.6-tensorflow-1.11.0/lib/python3.6/site-packages/tensorflow/aux-bin/tflite_convert: interpreter directive changed from "/usr/bin/env python" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/6ckfdl9l0vny7mnsq6my57dp0i0pkclr-python3.6-tensorflow-1.11.0...
wrapping `/nix/store/6ckfdl9l0vny7mnsq6my57dp0i0pkclr-python3.6-tensorflow-1.11.0/bin/freeze_graph'...
wrapping `/nix/store/6ckfdl9l0vny7mnsq6my57dp0i0pkclr-python3.6-tensorflow-1.11.0/bin/toco'...
wrapping `/nix/store/6ckfdl9l0vny7mnsq6my57dp0i0pkclr-python3.6-tensorflow-1.11.0/bin/saved_model_cli'...
wrapping `/nix/store/6ckfdl9l0vny7mnsq6my57dp0i0pkclr-python3.6-tensorflow-1.11.0/bin/tflite_convert'...
wrapping `/nix/store/6ckfdl9l0vny7mnsq6my57dp0i0pkclr-python3.6-tensorflow-1.11.0/bin/toco_from_protos'...
/nix/store/6ckfdl9l0vny7mnsq6my57dp0i0pkclr-python3.6-tensorflow-1.11.0
/nix/store/3n27wdjsqiaj26n340acm55zykf55pz5-python2.7-tensorflow-1.11.0
```
