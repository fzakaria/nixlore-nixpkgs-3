From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fiona: Fix darwin build
Date: Sun, 09 Sep 2018 19:40:19 +0000
Message-ID: <46435.c419739638@nixpkgs.nixlore.dev>
In-Reply-To: <46435@nixpkgs.nixlore.dev>
References: <46435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46435#issuecomment-419739638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46435&attempt_id=358673b9-64e7-453f-995a-1632b463f4f1)

Attempted: python27Packages.fiona, python36Packages.fiona

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed Fiona-1.7.13
/private/tmp/nix-build-python3.6-Fiona-1.7.13.drv-0/Fiona-1.7.13
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/07wxgzns4p8q063w7pa101a29gnkgvz9-python3.6-Fiona-1.7.13/lib  /nix/store/07wxgzns4p8q063w7pa101a29gnkgvz9-python3.6-Fiona-1.7.13/bin
patching script interpreter paths in /nix/store/07wxgzns4p8q063w7pa101a29gnkgvz9-python3.6-Fiona-1.7.13
wrapping `/nix/store/07wxgzns4p8q063w7pa101a29gnkgvz9-python3.6-Fiona-1.7.13/bin/fio'...
/nix/store/37rhgngxmpg6r703rlyz3mr2pr6n5ygr-python2.7-Fiona-1.7.13
/nix/store/07wxgzns4p8q063w7pa101a29gnkgvz9-python3.6-Fiona-1.7.13
```
