From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 14 Mar 2018 13:47:40 +0000
Message-ID: <30429.c373026321@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-373026321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=9747a113-fb47-4acb-992b-90a912c542e6)

Attempted: alot, gpgme

Partial log (click to expand)
```
OSError: [Errno 2] No such file or directory: '/tmp/nix-build-python2.7-alot-0.7.drv-0/tmp5UXmy4/S.gpg-agent.extra'

----------------------------------------------------------------------
Ran 340 tests in 5.004s

FAILED (errors=5, expected failures=2)
Test failed: <unittest.runner.TextTestResult run=340 errors=5 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=340 errors=5 failures=0>
builder for ‘/nix/store/5ll1ah7di63r2dk3fxfggazg0rqvmlhr-python2.7-alot-0.7.drv’ failed with exit code 1
error: build of ‘/nix/store/5ll1ah7di63r2dk3fxfggazg0rqvmlhr-python2.7-alot-0.7.drv’ failed
```
