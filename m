From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-sam-translator: init at 1.5.4
Date: Thu, 07 Jun 2018 15:01:24 +0000
Message-ID: <41474.c395453064@nixpkgs.nixlore.dev>
In-Reply-To: <41474@nixpkgs.nixlore.dev>
References: <41474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41474#issuecomment-395453064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41474&attempt_id=221a9e53-050d-41cb-8f19-b27ea44ae0e7)

Attempted: python2.pkgs.aws-sam-translator, python3.pkgs.aws-sam-translator

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwhd7fp745z3v2z13ivdgbfyy2mvmdvk-python2.7-aws-sam-translator-1.5.4/lib
Processing ./aws_sam_translator-1.5.4-py3-none-any.whl
patching script interpreter paths in /nix/store/lwhd7fp745z3v2z13ivdgbfyy2mvmdvk-python2.7-aws-sam-translator-1.5.4
checking for references to /build in /nix/store/lwhd7fp745z3v2z13ivdgbfyy2mvmdvk-python2.7-aws-sam-translator-1.5.4...
Collecting enum34~=1.1 (from aws-sam-translator==1.5.4)
  Could not find a version that satisfies the requirement enum34~=1.1 (from aws-sam-translator==1.5.4) (from versions: )
No matching distribution found for enum34~=1.1 (from aws-sam-translator==1.5.4)
builder for '/nix/store/m0vzprvl7040c8rx7nvq7b3cggv09gxh-python3.6-aws-sam-translator-1.5.4.drv' failed with exit code 1
error: build of '/nix/store/m0vzprvl7040c8rx7nvq7b3cggv09gxh-python3.6-aws-sam-translator-1.5.4.drv' failed
```
