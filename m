From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.10.9 -> 2018.10.13
Date: Fri, 26 Oct 2018 21:39:43 +0000
Message-ID: <49196.c433550787@nixpkgs.nixlore.dev>
In-Reply-To: <49196@nixpkgs.nixlore.dev>
References: <49196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49196#issuecomment-433550787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49196&attempt_id=9ee4f0c9-9796-4a51-95f0-03dd2e8107db)

Attempted: pipenv

Partial log (click to expand)
```
  The scripts pipenv and pipenv-resolver are installed in '/nix/store/vfb77dq4bc9yxnv7h4rzgc47zjcncr7g-pipenv-2018.10.13/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pipenv-2018.10.13
/private/tmp/nix-build-pipenv-2018.10.13.drv-0/pipenv-2018.10.13
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vfb77dq4bc9yxnv7h4rzgc47zjcncr7g-pipenv-2018.10.13/lib  /nix/store/vfb77dq4bc9yxnv7h4rzgc47zjcncr7g-pipenv-2018.10.13/bin
patching script interpreter paths in /nix/store/vfb77dq4bc9yxnv7h4rzgc47zjcncr7g-pipenv-2018.10.13
wrapping `/nix/store/vfb77dq4bc9yxnv7h4rzgc47zjcncr7g-pipenv-2018.10.13/bin/pipenv'...
wrapping `/nix/store/vfb77dq4bc9yxnv7h4rzgc47zjcncr7g-pipenv-2018.10.13/bin/pipenv-resolver'...
```
