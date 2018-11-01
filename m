From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Thu, 01 Nov 2018 09:56:17 +0000
Message-ID: <49342.c434990500@nixpkgs.nixlore.dev>
In-Reply-To: <49342@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#issuecomment-434990500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49342&attempt_id=64ca9656-b5a1-4fe9-bf57-caacd2046784)

Attempted: python2.pkgs.trueskill, python3.pkgs.trueskill

Partial log (click to expand)
```
/private/tmp/nix-build-python2.7-trueskill-0.4.5.drv-0/trueskill-0.4.5
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j802cf2s55ch6rkb8g8dy2bskqw6kl9r-python3.6-trueskill-0.4.5/lib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3c6nykkmpiigy8x0dlc23qicch4c9j4n-python2.7-trueskill-0.4.5/lib
patching script interpreter paths in /nix/store/j802cf2s55ch6rkb8g8dy2bskqw6kl9r-python3.6-trueskill-0.4.5
patching script interpreter paths in /nix/store/3c6nykkmpiigy8x0dlc23qicch4c9j4n-python2.7-trueskill-0.4.5
/nix/store/3c6nykkmpiigy8x0dlc23qicch4c9j4n-python2.7-trueskill-0.4.5
/nix/store/j802cf2s55ch6rkb8g8dy2bskqw6kl9r-python3.6-trueskill-0.4.5
```
