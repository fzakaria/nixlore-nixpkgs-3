From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-sam-translator: init at 1.5.4
Date: Mon, 11 Jun 2018 14:44:42 +0000
Message-ID: <41474.c396268963@nixpkgs.nixlore.dev>
In-Reply-To: <41474@nixpkgs.nixlore.dev>
References: <41474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41474#issuecomment-396268963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41474&attempt_id=4d39a742-b77e-4351-8ff4-43f04d6ca277)

Attempted: python2.pkgs.aws-sam-translator

The following builds were skipped because they don't evaluate on aarch64-linux: python3.pkgs.aws-sam-translator

Partial log (click to expand)
```
Installing collected packages: aws-sam-translator
Successfully installed aws-sam-translator-1.5.4
/build/aws-sam-translator-1.5.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lwhd7fp745z3v2z13ivdgbfyy2mvmdvk-python2.7-aws-sam-translator-1.5.4
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwhd7fp745z3v2z13ivdgbfyy2mvmdvk-python2.7-aws-sam-translator-1.5.4/lib
patching script interpreter paths in /nix/store/lwhd7fp745z3v2z13ivdgbfyy2mvmdvk-python2.7-aws-sam-translator-1.5.4
checking for references to /build in /nix/store/lwhd7fp745z3v2z13ivdgbfyy2mvmdvk-python2.7-aws-sam-translator-1.5.4...
/nix/store/lwhd7fp745z3v2z13ivdgbfyy2mvmdvk-python2.7-aws-sam-translator-1.5.4
```
