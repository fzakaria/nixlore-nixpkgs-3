From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pudb: 2016.2 -> 2018.1
Date: Wed, 24 Oct 2018 09:29:45 +0000
Message-ID: <48975.c432584278@nixpkgs.nixlore.dev>
In-Reply-To: <48975@nixpkgs.nixlore.dev>
References: <48975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48975#issuecomment-432584278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48975&attempt_id=776a93ee-98db-4fa0-b8a8-f39051bdba3c)

Attempted: python36Packages.pudb

Partial log (click to expand)
```
  The script pudb3 is installed in '/nix/store/0b9b7hafqjlsrnraf637vhzsc28dyg0f-python3.6-pudb-2018.1/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pudb-2018.1
/private/tmp/nix-build-python3.6-pudb-2018.1.drv-0/pudb-2018.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0b9b7hafqjlsrnraf637vhzsc28dyg0f-python3.6-pudb-2018.1/lib  /nix/store/0b9b7hafqjlsrnraf637vhzsc28dyg0f-python3.6-pudb-2018.1/bin
patching script interpreter paths in /nix/store/0b9b7hafqjlsrnraf637vhzsc28dyg0f-python3.6-pudb-2018.1
wrapping `/nix/store/0b9b7hafqjlsrnraf637vhzsc28dyg0f-python3.6-pudb-2018.1/bin/pudb3'...
/nix/store/0b9b7hafqjlsrnraf637vhzsc28dyg0f-python3.6-pudb-2018.1
```
