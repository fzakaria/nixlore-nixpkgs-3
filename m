From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.7.1 -> 2018.10.9
Date: Sun, 14 Oct 2018 04:55:34 +0000
Message-ID: <48376.c429596700@nixpkgs.nixlore.dev>
In-Reply-To: <48376@nixpkgs.nixlore.dev>
References: <48376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48376#issuecomment-429596700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48376&attempt_id=3da389f4-d6ab-44f7-b730-d8c77bc850c9)

Attempted: pipenv

Partial log (click to expand)
```
  The scripts pipenv and pipenv-resolver are installed in '/nix/store/rlz0kq9rrn4pddvja28ws5h8asak12xp-pipenv-2018.10.9/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pipenv-2018.10.9
/private/tmp/nix-build-pipenv-2018.10.9.drv-0/pipenv-2018.10.9
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rlz0kq9rrn4pddvja28ws5h8asak12xp-pipenv-2018.10.9/lib  /nix/store/rlz0kq9rrn4pddvja28ws5h8asak12xp-pipenv-2018.10.9/bin
patching script interpreter paths in /nix/store/rlz0kq9rrn4pddvja28ws5h8asak12xp-pipenv-2018.10.9
wrapping `/nix/store/rlz0kq9rrn4pddvja28ws5h8asak12xp-pipenv-2018.10.9/bin/pipenv'...
wrapping `/nix/store/rlz0kq9rrn4pddvja28ws5h8asak12xp-pipenv-2018.10.9/bin/pipenv-resolver'...
```
