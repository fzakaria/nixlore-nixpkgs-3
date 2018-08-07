From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update to tensorflow 1.9
Date: Tue, 07 Aug 2018 11:56:32 +0000
Message-ID: <44599.c411031026@nixpkgs.nixlore.dev>
In-Reply-To: <44599@nixpkgs.nixlore.dev>
References: <44599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44599#issuecomment-411031026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44599&attempt_id=2adfcb7d-7306-4ddb-b763-a14ca252a5c2)

Attempted: python2.pkgs.tensorflow, python3.pkgs.tensorflow, python2.pkgs.tensorflow-tensorboard, python.pkgs.tensorflow-tensorboard

Partial log (click to expand)
```
checking for references to /build in /nix/store/riv635850ix9wy8rkc2x3vfkv3r1pc4n-python3.6-tensorflow-1.9.0...
wrapping `/nix/store/riv635850ix9wy8rkc2x3vfkv3r1pc4n-python3.6-tensorflow-1.9.0/bin/tflite_convert'...
wrapping `/nix/store/riv635850ix9wy8rkc2x3vfkv3r1pc4n-python3.6-tensorflow-1.9.0/bin/saved_model_cli'...
wrapping `/nix/store/riv635850ix9wy8rkc2x3vfkv3r1pc4n-python3.6-tensorflow-1.9.0/bin/toco_from_protos'...
wrapping `/nix/store/riv635850ix9wy8rkc2x3vfkv3r1pc4n-python3.6-tensorflow-1.9.0/bin/freeze_graph'...
wrapping `/nix/store/riv635850ix9wy8rkc2x3vfkv3r1pc4n-python3.6-tensorflow-1.9.0/bin/toco'...
/nix/store/2x04fpj223vq4hax91ic90p49245hg0s-python2.7-tensorflow-1.9.0
/nix/store/riv635850ix9wy8rkc2x3vfkv3r1pc4n-python3.6-tensorflow-1.9.0
/nix/store/kz72n8mlimhddw6qzfgkx7l58lx67ssj-python2.7-tensorflow-tensorboard-1.9.0
/nix/store/kz72n8mlimhddw6qzfgkx7l58lx67ssj-python2.7-tensorflow-tensorboard-1.9.0
```
