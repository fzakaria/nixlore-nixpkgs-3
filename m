From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perl: Text-Unaccent: fixup build
Date: Fri, 31 Aug 2018 10:27:31 +0000
Message-ID: <45768.c417622766@nixpkgs.nixlore.dev>
In-Reply-To: <45768@nixpkgs.nixlore.dev>
References: <45768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45768#issuecomment-417622766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45768&attempt_id=5fe455ac-2d02-449c-9f65-6e3d34e6b02c)

Attempted: perlPackages.TextUnaccent

Partial log (click to expand)
```
-------------------
t/unac.t (Wstat: 11 Tests: 0 Failed: 0)
  Non-zero wait status: 11
  Parse errors: Bad plan.  You planned 4 tests but ran 0.
Files=1, Tests=0,  0 wallclock secs ( 0.02 usr  0.00 sys +  0.01 cusr  0.00 csys =  0.03 CPU)
Result: FAIL
Failed 1/1 test programs. 0/0 subtests failed.
make: *** [Makefile:1025: test_dynamic] Error 255
builder for '/nix/store/jnpynv08v5jshnn87kxdg273ybd2mb8k-perl5.28.0-Text-Unaccent-1.08.drv' failed with exit code 2
error: build of '/nix/store/jnpynv08v5jshnn87kxdg273ybd2mb8k-perl5.28.0-Text-Unaccent-1.08.drv' failed
```
