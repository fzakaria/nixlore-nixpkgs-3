From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.marshmallow-sqlalchemy: 0.14.1 -> 0.15.0
Date: Sun, 18 Nov 2018 16:12:09 +0000
Message-ID: <49978.c439704319@nixpkgs.nixlore.dev>
In-Reply-To: <49978@nixpkgs.nixlore.dev>
References: <49978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49978#issuecomment-439704319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49978&attempt_id=849559ad-ab2f-460a-b29b-007976d4624e)

Attempted: python27Packages.marshmallow-sqlalchemy

Partial log (click to expand)
```
Requirement already satisfied: marshmallow>=2.0.0 in /nix/store/dx5l7j0mvd7bs5ch4cs9lpx19b4wn4jq-python2.7-marshmallow-2.15.6/lib/python2.7/site-packages (from marshmallow-sqlalchemy==0.15.0) (2.15.6)
Requirement already satisfied: SQLAlchemy>=0.9.7 in /nix/store/n3jdsqhn057hdx94hpp03qp627d38mdy-python2.7-SQLAlchemy-1.2.12/lib/python2.7/site-packages (from marshmallow-sqlalchemy==0.15.0) (1.2.12)
Installing collected packages: marshmallow-sqlalchemy
Successfully installed marshmallow-sqlalchemy-0.15.0
/private/tmp/nix-build-python2.7-marshmallow-sqlalchemy-0.15.0.drv-0/marshmallow-sqlalchemy-0.15.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/scljr0x6qpgfiqj4rxqcdzk7jqn76bps-python2.7-marshmallow-sqlalchemy-0.15.0/lib
patching script interpreter paths in /nix/store/scljr0x6qpgfiqj4rxqcdzk7jqn76bps-python2.7-marshmallow-sqlalchemy-0.15.0
/nix/store/scljr0x6qpgfiqj4rxqcdzk7jqn76bps-python2.7-marshmallow-sqlalchemy-0.15.0
```
