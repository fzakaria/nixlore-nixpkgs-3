From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Tue, 28 Aug 2018 16:12:15 +0000
Message-ID: <45709.c416646793@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-416646793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=e7edab7e-6256-4793-9fa1-cd819b98fffb)

Attempted: python3.pkgs.tensorflow, python2.pkgs.tensorflow

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1
/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/lib/python3.6/site-packages/tensorflow/aux-bin/tflite_convert: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1...
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/toco'...
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/saved_model_cli'...
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/tflite_convert'...
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/toco_from_protos'...
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/freeze_graph'...
/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1
/nix/store/85m63m4f503xfdb73ana1napizsz83zd-python2.7-tensorflow-1.10.1
```
