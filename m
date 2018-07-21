From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: 0.8.0 -> 0.9.0
Date: Sat, 21 Jul 2018 20:46:35 +0000
Message-ID: <43917.c406822598@nixpkgs.nixlore.dev>
In-Reply-To: <43917@nixpkgs.nixlore.dev>
References: <43917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43917#issuecomment-406822598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43917&attempt_id=02d56a83-60e1-4cd0-a148-15d1c3755ece)

Attempted: proselint

Partial log (click to expand)
```
Installing collected packages: proselint
  The script proselint is installed in '/nix/store/y7p5254p8gsmgkjjxvc02wpwxb0b2q38-proselint-0.9.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed proselint-0.9.0
/private/tmp/nix-build-proselint-0.9.0.drv-0/proselint-0.9.0
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y7p5254p8gsmgkjjxvc02wpwxb0b2q38-proselint-0.9.0/lib  /nix/store/y7p5254p8gsmgkjjxvc02wpwxb0b2q38-proselint-0.9.0/bin
patching script interpreter paths in /nix/store/y7p5254p8gsmgkjjxvc02wpwxb0b2q38-proselint-0.9.0
wrapping `/nix/store/y7p5254p8gsmgkjjxvc02wpwxb0b2q38-proselint-0.9.0/bin/proselint'...
```
