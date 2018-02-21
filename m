From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Mail-Sendmail: init at 0.80
Date: Wed, 21 Feb 2018 14:17:07 +0000
Message-ID: <35223.c367339829@nixpkgs.nixlore.dev>
In-Reply-To: <35223@nixpkgs.nixlore.dev>
References: <35223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35223#issuecomment-367339829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35223&attempt_id=78e6b51e-7fad-4085-b39a-01582490c0f9)

Partial log (click to expand)
```
Test Summary Report
-------------------
t/original.t (Wstat: 0 Tests: 2 Failed: 1)
  Failed test:  2
Files=1, Tests=2, 77 wallclock secs ( 0.02 usr  0.01 sys +  0.01 cusr  0.00 csys =  0.04 CPU)
Result: FAIL
Failed 1/1 test programs. 1/2 subtests failed.
make: *** [Makefile:861: test_dynamic] Error 255
builder for '/nix/store/mk9kgq11kib1hgx94rjlfp833ppwqaj4-perl-Mail-Sendmail-0.80.drv' failed with exit code 2
error: build of '/nix/store/mk9kgq11kib1hgx94rjlfp833ppwqaj4-perl-Mail-Sendmail-0.80.drv' failed
```
