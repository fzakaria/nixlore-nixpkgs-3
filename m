From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.foolscap: 0.12.6 -> 0.13.1
Date: Mon, 29 Oct 2018 11:11:17 +0000
Message-ID: <49012.c433872393@nixpkgs.nixlore.dev>
In-Reply-To: <49012@nixpkgs.nixlore.dev>
References: <49012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49012#issuecomment-433872393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49012&attempt_id=41aae903-c62f-4ab3-9474-0bc3ead889df)

Attempted: tahoe-lafs

Partial log (click to expand)
```
===============================================================================
[SUCCESS!?!]
Reason: 'fails on certain linux flavors: see ticket #2834'

allmydata.test.test_magic_folder.MockTest.test_move_tree
-------------------------------------------------------------------------------
Ran 1241 tests in 276.315s

PASSED (skips=10, expectedFailures=4, unexpectedSuccesses=1, successes=1226)
/nix/store/ydq31b2wfjdf3dr3mx7n4raf7h6y0zy3-tahoe-lafs-1.12.1
```
