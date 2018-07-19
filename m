From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.5.18 -> 2018.7.1
Date: Thu, 19 Jul 2018 17:33:02 +0000
Message-ID: <43823.c406355649@nixpkgs.nixlore.dev>
In-Reply-To: <43823@nixpkgs.nixlore.dev>
References: <43823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43823#issuecomment-406355649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43823&attempt_id=01aec6d8-c23d-49a8-a76f-f549ac5ba811)

Attempted: pipenv

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pipenv-2018.7.1
/private/tmp/nix-build-pipenv-2018.7.1.drv-0/pipenv-2018.7.1
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ma4cays8x8p98g47f2yrp49fdkq5nrjk-pipenv-2018.7.1/lib  /nix/store/ma4cays8x8p98g47f2yrp49fdkq5nrjk-pipenv-2018.7.1/bin
patching script interpreter paths in /nix/store/ma4cays8x8p98g47f2yrp49fdkq5nrjk-pipenv-2018.7.1
wrapping `/nix/store/ma4cays8x8p98g47f2yrp49fdkq5nrjk-pipenv-2018.7.1/bin/pewtwo'...
wrapping `/nix/store/ma4cays8x8p98g47f2yrp49fdkq5nrjk-pipenv-2018.7.1/bin/pipenv'...
wrapping `/nix/store/ma4cays8x8p98g47f2yrp49fdkq5nrjk-pipenv-2018.7.1/bin/pipenv-resolver'...
```
