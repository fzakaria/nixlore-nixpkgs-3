From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Mon, 29 Oct 2018 02:27:12 +0000
Message-ID: <49342.c433769671@nixpkgs.nixlore.dev>
In-Reply-To: <49342@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#issuecomment-433769671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49342&attempt_id=75db35c7-8e4a-486a-95a5-f20883bc1c36)

Attempted: python2Packages.trueskill, python3Packages.trueskill

Partial log (click to expand)
```
Requirement already satisfied: six in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from trueskill==0.4.5) (1.11.0)
Installing collected packages: trueskill
Successfully installed trueskill-0.4.5
/private/tmp/nix-build-python3.6-trueskill-0.4.5.drv-0/trueskill-0.4.5
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lwnmyv0qs163gw8lg2z61p6wiyirq2c-python3.6-trueskill-0.4.5/lib
patching script interpreter paths in /nix/store/8lwnmyv0qs163gw8lg2z61p6wiyirq2c-python3.6-trueskill-0.4.5
/nix/store/cx5sxbi3ai3c0kpaackdalqzq141xrb7-python2.7-trueskill-0.4.5
/nix/store/8lwnmyv0qs163gw8lg2z61p6wiyirq2c-python3.6-trueskill-0.4.5
```
