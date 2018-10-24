From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.outcome: 0.1.0 -> 1.0.0
Date: Wed, 24 Oct 2018 09:43:53 +0000
Message-ID: <48978.c432588894@nixpkgs.nixlore.dev>
In-Reply-To: <48978@nixpkgs.nixlore.dev>
References: <48978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48978#issuecomment-432588894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48978&attempt_id=376827d8-4c6f-49f3-9507-a6ac5f332f6d)

Attempted: python36Packages.outcome

Partial log (click to expand)
```
Processing ./outcome-1.0.0-py2.py3-none-any.whl
Requirement already satisfied: attrs in /nix/store/70ks5c1wk1crwsqgrcdbxkb5d9fxd0ny-python3.6-attrs-18.1.0/lib/python3.6/site-packages (from outcome==1.0.0) (18.1.0)
Installing collected packages: outcome
Successfully installed outcome-1.0.0
/private/tmp/nix-build-python3.6-outcome-1.0.0.drv-0/outcome-1.0.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ci3fkk2rbafnmgqyivl6r6if561zvbc-python3.6-outcome-1.0.0/lib
patching script interpreter paths in /nix/store/4ci3fkk2rbafnmgqyivl6r6if561zvbc-python3.6-outcome-1.0.0
/nix/store/4ci3fkk2rbafnmgqyivl6r6if561zvbc-python3.6-outcome-1.0.0
```
