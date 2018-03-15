From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Thu, 15 Mar 2018 12:36:24 +0000
Message-ID: <37044.c373361237@nixpkgs.nixlore.dev>
In-Reply-To: <37044@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373361237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37044&attempt_id=b9796f10-aeac-45bb-9e40-ccc39d80e2fd)

Attempted: python2.pkgs.tensorflow, python3.pkgs.tensorflow

Partial log (click to expand)
```
wrapping `/nix/store/1cpbj3b42637715mkqj8aqkgk22x6m2n-python3.6-tensorflow-1.5.0/bin/toco'...
wrapping `/nix/store/1cpbj3b42637715mkqj8aqkgk22x6m2n-python3.6-tensorflow-1.5.0/bin/toco_from_protos'...
patching script interpreter paths in /nix/store/0vbwkg50jirxlipi69qr631bnwj9qjjw-python2.7-tensorflow-1.5.0
wrapping `/nix/store/0vbwkg50jirxlipi69qr631bnwj9qjjw-python2.7-tensorflow-1.5.0/bin/freeze_graph'...
wrapping `/nix/store/0vbwkg50jirxlipi69qr631bnwj9qjjw-python2.7-tensorflow-1.5.0/bin/saved_model_cli'...
wrapping `/nix/store/0vbwkg50jirxlipi69qr631bnwj9qjjw-python2.7-tensorflow-1.5.0/bin/tensorboard'...
wrapping `/nix/store/0vbwkg50jirxlipi69qr631bnwj9qjjw-python2.7-tensorflow-1.5.0/bin/toco'...
wrapping `/nix/store/0vbwkg50jirxlipi69qr631bnwj9qjjw-python2.7-tensorflow-1.5.0/bin/toco_from_protos'...
/nix/store/0vbwkg50jirxlipi69qr631bnwj9qjjw-python2.7-tensorflow-1.5.0
/nix/store/1cpbj3b42637715mkqj8aqkgk22x6m2n-python3.6-tensorflow-1.5.0
```
