From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Thu, 30 Aug 2018 07:12:06 +0000
Message-ID: <45709.c417213918@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-417213918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=6cdd1e52-44d6-4498-abcf-bc6259c3519b)

Attempted: protobuf3_6, python3.pkgs.tensorflow, python2.pkgs.tensorflow, python3.pkgs.tensorflow-tensorboard, python2.pkgs.tensorflow-tensorboard

Partial log (click to expand)
```
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/freeze_graph'...
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/toco'...
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/saved_model_cli'...
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/toco_from_protos'...
wrapping `/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1/bin/tflite_convert'...
/nix/store/1krnj68gh7b5cg3qpcf291k9g5gy1ky7-protobuf-3.6.1
/nix/store/li1j6jpgin0h8x9w34nxcc3p3d3vncyq-python3.6-tensorflow-1.10.1
/nix/store/85m63m4f503xfdb73ana1napizsz83zd-python2.7-tensorflow-1.10.1
/nix/store/033z8afzig8h59r3bn2c0rn878jpg92z-python3.6-tensorflow-tensorboard-1.10.0
/nix/store/hczcsrmqhvaqd5ccc882sp78fw2z501d-python2.7-tensorflow-tensorboard-1.10.0
```
