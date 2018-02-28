From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] move python packages owned by makefu into separate folders in python-modules
Date: Wed, 28 Feb 2018 07:42:05 +0000
Message-ID: <35842.c369148765@nixpkgs.nixlore.dev>
In-Reply-To: <35842@nixpkgs.nixlore.dev>
References: <35842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35842#issuecomment-369148765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35842&attempt_id=6e04b9b9-6ab5-49c4-b773-f1f1d053fd42)

Partial log (click to expand)
```
Simple test that the appropriate command hooks run at the ... ok
d2to1.tests.test_hooks.TestHooks.test_global_setup_hooks
Test that setup_hooks listed in the [global] section of setup.cfg are ... ok

----------------------------------------------------------------------
Ran 6 tests in 4.638s

OK
/nix/store/pgfv5b2xa2w7ndfj0abj419jgy85knnw-python2.7-d2to1-0.2.12
/nix/store/xmjs8mmd01dqn34dk8dvrm9kn5h18jwf-python3.6-d2to1-0.2.12
```
