From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Fri, 16 Mar 2018 00:30:49 +0000
Message-ID: <37044.c373565586@nixpkgs.nixlore.dev>
In-Reply-To: <37044@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373565586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37044&attempt_id=3450078f-c8a8-4796-8b05-3d77690b1a37)

Attempted: python3.pkgs.tensorflow

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wrwk5hfnn5p4wrradqjy6q6fsmdjxlry-python3.6-tensorflow-1.5.0/lib  /nix/store/wrwk5hfnn5p4wrradqjy6q6fsmdjxlry-python3.6-tensorflow-1.5.0/bin
patching script interpreter paths in /nix/store/wrwk5hfnn5p4wrradqjy6q6fsmdjxlry-python3.6-tensorflow-1.5.0
wrapping `/nix/store/wrwk5hfnn5p4wrradqjy6q6fsmdjxlry-python3.6-tensorflow-1.5.0/bin/toco_from_protos'...
wrapping `/nix/store/wrwk5hfnn5p4wrradqjy6q6fsmdjxlry-python3.6-tensorflow-1.5.0/bin/freeze_graph'...
wrapping `/nix/store/wrwk5hfnn5p4wrradqjy6q6fsmdjxlry-python3.6-tensorflow-1.5.0/bin/tensorboard'...
wrapping `/nix/store/wrwk5hfnn5p4wrradqjy6q6fsmdjxlry-python3.6-tensorflow-1.5.0/bin/saved_model_cli'...
wrapping `/nix/store/wrwk5hfnn5p4wrradqjy6q6fsmdjxlry-python3.6-tensorflow-1.5.0/bin/toco'...
/nix/store/wrwk5hfnn5p4wrradqjy6q6fsmdjxlry-python3.6-tensorflow-1.5.0
```
