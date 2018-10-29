From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.foolscap: 0.12.6 -> 0.13.1
Date: Mon, 29 Oct 2018 11:15:06 +0000
Message-ID: <49012.c433873435@nixpkgs.nixlore.dev>
In-Reply-To: <49012@nixpkgs.nixlore.dev>
References: <49012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49012#issuecomment-433873435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49012&attempt_id=10852e69-ca25-4869-a3bc-0938abd01f02)

Attempted: tahoe-lafs

Partial log (click to expand)
```
===============================================================================
[SUCCESS!?!]
Reason: 'fails on certain linux flavors: see ticket #2834'

allmydata.test.test_magic_folder.MockTest.test_move_tree
-------------------------------------------------------------------------------
Ran 1241 tests in 530.262s

PASSED (skips=10, expectedFailures=4, unexpectedSuccesses=1, successes=1226)
/nix/store/1rzg0c6bkknvyglsg2v92pc6k5n958ic-tahoe-lafs-1.12.1
```
