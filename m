From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Mail-Sendmail: init at 0.80
Date: Wed, 21 Feb 2018 14:16:01 +0000
Message-ID: <35223.c367339493@nixpkgs.nixlore.dev>
In-Reply-To: <35223@nixpkgs.nixlore.dev>
References: <35223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35223#issuecomment-367339493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35223&attempt_id=87a9f226-7e21-46bb-8b50-b630438164a4)

Partial log (click to expand)
```
t/getnameinfo.t (Wstat: 512 Tests: 13 Failed: 2)
  Failed tests:  9-10
  Non-zero exit status: 2
Files=7, Tests=136,  3 wallclock secs ( 0.06 usr  0.02 sys +  0.22 cusr  0.05 csys =  0.35 CPU)
Result: FAIL
Failed 1/7 test programs. 2/136 subtests failed.
make: *** [Makefile:1012: test_dynamic] Error 255
builder for ‘/nix/store/24ivyp12hq1nl29y0ap0iy9v1m57pmc4-perl-Socket-2.020.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/rcwsyi3agkrdmxy9mhp7kmxzcpdnh10v-perl-Mail-Sendmail-0.80.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/rcwsyi3agkrdmxy9mhp7kmxzcpdnh10v-perl-Mail-Sendmail-0.80.drv’ failed
```
