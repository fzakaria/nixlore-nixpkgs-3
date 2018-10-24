From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.d2to1: 0.2.12 -> 0.2.12.post1
Date: Wed, 24 Oct 2018 14:16:34 +0000
Message-ID: <49015.c432675870@nixpkgs.nixlore.dev>
In-Reply-To: <49015@nixpkgs.nixlore.dev>
References: <49015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49015#issuecomment-432675870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49015&attempt_id=2ecfa2ac-2d86-4ae9-a806-06f01dabbb98)

Attempted: python36Packages.d2to1

Partial log (click to expand)
```
d2to1.tests.test_hooks.TestHooks.test_command_hooks
Simple test that the appropriate command hooks run at the ... ok
d2to1.tests.test_hooks.TestHooks.test_global_setup_hooks
Test that setup_hooks listed in the [global] section of setup.cfg are ... ok

----------------------------------------------------------------------
Ran 6 tests in 4.893s

OK
/nix/store/js6ln66q265fd411d9l1g9phrak1d25s-python3.6-d2to1-0.2.12.post1
```
