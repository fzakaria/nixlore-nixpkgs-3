From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoke: 1.1.1 -> 1.2.0
Date: Sun, 14 Oct 2018 15:34:47 +0000
Message-ID: <48408.c429636155@nixpkgs.nixlore.dev>
In-Reply-To: <48408@nixpkgs.nixlore.dev>
References: <48408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48408#issuecomment-429636155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48408&attempt_id=6810984b-f613-4fb5-8a91-89c01550480c)

Attempted: python27Packages.invoke, python36Packages.invoke, pipenv

Partial log (click to expand)
```
  The scripts pipenv and pipenv-resolver are installed in '/nix/store/3zj29k6bk9xg1x5kjm6v1dxlz3ir5vqx-pipenv-2018.10.9/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pipenv-2018.10.9
/private/tmp/nix-build-pipenv-2018.10.9.drv-0/pipenv-2018.10.9
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zj29k6bk9xg1x5kjm6v1dxlz3ir5vqx-pipenv-2018.10.9/lib  /nix/store/3zj29k6bk9xg1x5kjm6v1dxlz3ir5vqx-pipenv-2018.10.9/bin
patching script interpreter paths in /nix/store/3zj29k6bk9xg1x5kjm6v1dxlz3ir5vqx-pipenv-2018.10.9
wrapping `/nix/store/3zj29k6bk9xg1x5kjm6v1dxlz3ir5vqx-pipenv-2018.10.9/bin/pipenv'...
wrapping `/nix/store/3zj29k6bk9xg1x5kjm6v1dxlz3ir5vqx-pipenv-2018.10.9/bin/pipenv-resolver'...
```
