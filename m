From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Thu, 05 Apr 2018 11:42:32 +0000
Message-ID: <37044.c378908019@nixpkgs.nixlore.dev>
In-Reply-To: <37044@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-378908019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37044&attempt_id=1174626f-95d9-4ed5-9138-703596b82a9c)

Attempted: python3.pkgs.tensorflow

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.tensorflow

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bvrx21q3gr7m8y5yp2v88yzij4pz6b76-python3.6-tensorflow-1.5.0/lib  /nix/store/bvrx21q3gr7m8y5yp2v88yzij4pz6b76-python3.6-tensorflow-1.5.0/bin
patching script interpreter paths in /nix/store/bvrx21q3gr7m8y5yp2v88yzij4pz6b76-python3.6-tensorflow-1.5.0
wrapping `/nix/store/bvrx21q3gr7m8y5yp2v88yzij4pz6b76-python3.6-tensorflow-1.5.0/bin/freeze_graph'...
wrapping `/nix/store/bvrx21q3gr7m8y5yp2v88yzij4pz6b76-python3.6-tensorflow-1.5.0/bin/saved_model_cli'...
wrapping `/nix/store/bvrx21q3gr7m8y5yp2v88yzij4pz6b76-python3.6-tensorflow-1.5.0/bin/tensorboard'...
wrapping `/nix/store/bvrx21q3gr7m8y5yp2v88yzij4pz6b76-python3.6-tensorflow-1.5.0/bin/toco'...
wrapping `/nix/store/bvrx21q3gr7m8y5yp2v88yzij4pz6b76-python3.6-tensorflow-1.5.0/bin/toco_from_protos'...
/nix/store/bvrx21q3gr7m8y5yp2v88yzij4pz6b76-python3.6-tensorflow-1.5.0
```
