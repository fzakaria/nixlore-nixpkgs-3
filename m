From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: grpcio: 1.12.1 -> 1.13.0
Date: Mon, 02 Jul 2018 14:42:01 +0000
Message-ID: <42854.c401828781@nixpkgs.nixlore.dev>
In-Reply-To: <42854@nixpkgs.nixlore.dev>
References: <42854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42854#issuecomment-401828781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42854&attempt_id=0a94d5ed-eda9-47d1-a592-aa5fa70bad65)

Attempted: python2.pkgs.tensorflow

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1/lib  /nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1/bin
patching script interpreter paths in /nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1
checking for references to /build in /nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1...
wrapping `/nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1/bin/freeze_graph'...
wrapping `/nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1/bin/toco'...
wrapping `/nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1/bin/saved_model_cli'...
wrapping `/nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1/bin/tensorboard'...
wrapping `/nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1/bin/toco_from_protos'...
/nix/store/28958q2nf8q6wv8ss6wrxi0iyjx5s0i0-python2.7-tensorflow-1.7.1
```
