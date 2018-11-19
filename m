From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.10.13 -> 2018.11.14
Date: Mon, 19 Nov 2018 00:50:38 +0000
Message-ID: <50651.c439742063@nixpkgs.nixlore.dev>
In-Reply-To: <50651@nixpkgs.nixlore.dev>
References: <50651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50651#issuecomment-439742063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50651&attempt_id=6b9efcdf-0d6f-484d-9bad-9f468f8af31f)

Attempted: pipenv

Partial log (click to expand)
```
  The scripts pipenv and pipenv-resolver are installed in '/nix/store/yscfhl2shiwj74j9clrr892c5ay05wwz-pipenv-2018.11.14/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pipenv-2018.11.14
/private/tmp/nix-build-pipenv-2018.11.14.drv-0/pipenv-2018.11.14
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yscfhl2shiwj74j9clrr892c5ay05wwz-pipenv-2018.11.14/lib  /nix/store/yscfhl2shiwj74j9clrr892c5ay05wwz-pipenv-2018.11.14/bin
patching script interpreter paths in /nix/store/yscfhl2shiwj74j9clrr892c5ay05wwz-pipenv-2018.11.14
wrapping `/nix/store/yscfhl2shiwj74j9clrr892c5ay05wwz-pipenv-2018.11.14/bin/pipenv'...
wrapping `/nix/store/yscfhl2shiwj74j9clrr892c5ay05wwz-pipenv-2018.11.14/bin/pipenv-resolver'...
```
