From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.d2to1: 0.2.12 -> 0.2.12.post1
Date: Wed, 24 Oct 2018 14:16:30 +0000
Message-ID: <49015.c432675840@nixpkgs.nixlore.dev>
In-Reply-To: <49015@nixpkgs.nixlore.dev>
References: <49015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49015#issuecomment-432675840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49015&attempt_id=c7976f2d-d35e-47cc-8d9b-13d937d27150)

Attempted: python36Packages.d2to1

Partial log (click to expand)
```
d2to1.tests.test_hooks.TestHooks.test_command_hooks
Simple test that the appropriate command hooks run at the ... ok
d2to1.tests.test_hooks.TestHooks.test_global_setup_hooks
Test that setup_hooks listed in the [global] section of setup.cfg are ... ok

----------------------------------------------------------------------
Ran 6 tests in 9.018s

OK
/nix/store/q7hspphpmm2y7yj7r69p6jknvxrgnnah-python3.6-d2to1-0.2.12.post1
```
