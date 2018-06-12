From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: repair postFixup phase
Date: Tue, 12 Jun 2018 09:39:32 +0000
Message-ID: <41878.c396529877@nixpkgs.nixlore.dev>
In-Reply-To: <41878@nixpkgs.nixlore.dev>
References: <41878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41878#issuecomment-396529877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41878&attempt_id=5c0e405a-29b3-4fec-b554-5f9c38425d29)

Attempted: python.pkgs.tensorflow, python3.pkgs.tensorflow

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1/lib  /nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1/bin
patching script interpreter paths in /nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1
checking for references to /build in /nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1...
wrapping `/nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1/bin/freeze_graph'...
wrapping `/nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1/bin/toco'...
wrapping `/nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1/bin/saved_model_cli'...
wrapping `/nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1/bin/tensorboard'...
wrapping `/nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1/bin/toco_from_protos'...
/nix/store/f1yi95b2cvrs98yy6l4gihrm29xs7crc-python2.7-tensorflow-1.7.1
/nix/store/bphmd0bdy45kg6nvidlvg239wga9q5ax-python3.6-tensorflow-1.7.1
```
