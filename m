From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Mail-Sendmail: init at 0.80
Date: Wed, 21 Feb 2018 14:15:59 +0000
Message-ID: <35223.c367339479@nixpkgs.nixlore.dev>
In-Reply-To: <35223@nixpkgs.nixlore.dev>
References: <35223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35223#issuecomment-367339479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35223&attempt_id=ea97b709-da05-4272-bc0b-17e80bb61d7b)

Partial log (click to expand)
```
t/getnameinfo.t (Wstat: 512 Tests: 13 Failed: 2)
  Failed tests:  9-10
  Non-zero exit status: 2
Files=7, Tests=136,  4 wallclock secs ( 0.10 usr  0.04 sys +  0.57 cusr  0.12 csys =  0.83 CPU)
Result: FAIL
Failed 1/7 test programs. 2/136 subtests failed.
make: *** [Makefile:1012: test_dynamic] Error 255
builder for '/nix/store/7gri6r3pm2dlijm1pyv5d1g1dsjb28nn-perl-Socket-2.020.drv' failed with exit code 2
cannot build derivation '/nix/store/f9igyjwxcmgc3gp4mlb4553kg6iyc263-perl-Mail-Sendmail-0.80.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f9igyjwxcmgc3gp4mlb4553kg6iyc263-perl-Mail-Sendmail-0.80.drv' failed
```
