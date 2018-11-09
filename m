From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.marshmallow-sqlalchemy: 0.14.1 -> 0.15.0
Date: Fri, 09 Nov 2018 04:50:06 +0000
Message-ID: <49978.c437249406@nixpkgs.nixlore.dev>
In-Reply-To: <49978@nixpkgs.nixlore.dev>
References: <49978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49978#issuecomment-437249406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49978&attempt_id=587dabcc-f1dd-4630-9ecf-eb5fc8e27382)

Attempted: python36Packages.marshmallow-sqlalchemy

Partial log (click to expand)
```
Requirement already satisfied: SQLAlchemy>=0.9.7 in /nix/store/yjkvllix1dksbg603w58d0xqlqc30qk8-python3.6-SQLAlchemy-1.2.12/lib/python3.6/site-packages (from marshmallow-sqlalchemy==0.15.0) (1.2.12)
Requirement already satisfied: marshmallow>=2.0.0 in /nix/store/imxamcy0ahgi56msrlmld0dz0621k6dc-python3.6-marshmallow-2.15.6/lib/python3.6/site-packages (from marshmallow-sqlalchemy==0.15.0) (2.15.6)
Installing collected packages: marshmallow-sqlalchemy
Successfully installed marshmallow-sqlalchemy-0.15.0
/private/tmp/nix-build-python3.6-marshmallow-sqlalchemy-0.15.0.drv-0/marshmallow-sqlalchemy-0.15.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqsbx1r87nykrxkznw92g4ymilvx3hlr-python3.6-marshmallow-sqlalchemy-0.15.0/lib
patching script interpreter paths in /nix/store/hqsbx1r87nykrxkznw92g4ymilvx3hlr-python3.6-marshmallow-sqlalchemy-0.15.0
/nix/store/hqsbx1r87nykrxkznw92g4ymilvx3hlr-python3.6-marshmallow-sqlalchemy-0.15.0
```
