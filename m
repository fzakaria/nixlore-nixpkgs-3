From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.yamllint: 1.12.1 -> 1.13.0
Date: Sun, 18 Nov 2018 12:38:40 +0000
Message-ID: <50583.c439689814@nixpkgs.nixlore.dev>
In-Reply-To: <50583@nixpkgs.nixlore.dev>
References: <50583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50583#issuecomment-439689814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50583&attempt_id=12242819-a309-4ae7-b57b-79ef33ed778b)

Attempted: python36Packages.yamllint

Partial log (click to expand)
```
  The script yamllint is installed in '/nix/store/5ndmhi166msqmqkg23mnhbjpbdyw2q25-python3.6-yamllint-1.13.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed yamllint-1.13.0
/private/tmp/nix-build-python3.6-yamllint-1.13.0.drv-0/yamllint-1.13.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ndmhi166msqmqkg23mnhbjpbdyw2q25-python3.6-yamllint-1.13.0/lib  /nix/store/5ndmhi166msqmqkg23mnhbjpbdyw2q25-python3.6-yamllint-1.13.0/bin
patching script interpreter paths in /nix/store/5ndmhi166msqmqkg23mnhbjpbdyw2q25-python3.6-yamllint-1.13.0
wrapping `/nix/store/5ndmhi166msqmqkg23mnhbjpbdyw2q25-python3.6-yamllint-1.13.0/bin/yamllint'...
/nix/store/5ndmhi166msqmqkg23mnhbjpbdyw2q25-python3.6-yamllint-1.13.0
```
