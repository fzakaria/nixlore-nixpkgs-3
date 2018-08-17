From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: 0.10.0 -> 0.10.2
Date: Fri, 17 Aug 2018 02:45:07 +0000
Message-ID: <45170.c413741818@nixpkgs.nixlore.dev>
In-Reply-To: <45170@nixpkgs.nixlore.dev>
References: <45170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45170#issuecomment-413741818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45170&attempt_id=79832afd-6189-4064-959f-b99c98051b33)

Attempted: proselint

Partial log (click to expand)
```
Installing collected packages: proselint
  The script proselint is installed in '/nix/store/zaps5ghiq44kj0cmx9kmixzyb6yyhfk5-proselint-0.10.2/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed proselint-0.10.2
/private/tmp/nix-build-proselint-0.10.2.drv-0/proselint-0.10.2
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zaps5ghiq44kj0cmx9kmixzyb6yyhfk5-proselint-0.10.2/lib  /nix/store/zaps5ghiq44kj0cmx9kmixzyb6yyhfk5-proselint-0.10.2/bin
patching script interpreter paths in /nix/store/zaps5ghiq44kj0cmx9kmixzyb6yyhfk5-proselint-0.10.2
wrapping `/nix/store/zaps5ghiq44kj0cmx9kmixzyb6yyhfk5-proselint-0.10.2/bin/proselint'...
```
