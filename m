From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 14 Mar 2018 13:45:11 +0000
Message-ID: <30429.c373025505@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-373025505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=a9622772-4ded-41ff-97a1-6a5b84d34bd4)

Attempted: alot, gpgme

Partial log (click to expand)
```
AssertionError: Expected 'notify' to not have been called. Called 1 times.

----------------------------------------------------------------------
Ran 340 tests in 13.025s

FAILED (errors=3, expected failures=2)
Test failed: <unittest.runner.TextTestResult run=340 errors=3 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=340 errors=3 failures=0>
builder for '/nix/store/671hydwkwy93cgabbz2vx3f0wl43gkk9-python2.7-alot-0.7.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/671hydwkwy93cgabbz2vx3f0wl43gkk9-python2.7-alot-0.7.drv' failed
```
