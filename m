From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tahoe-lafs: install documentation, run tests
Date: Fri, 30 Mar 2018 07:10:26 +0000
Message-ID: <38110.c377462922@nixpkgs.nixlore.dev>
In-Reply-To: <38110@nixpkgs.nixlore.dev>
References: <38110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38110#issuecomment-377462922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38110&attempt_id=a69267d0-433d-4978-8ac7-d927e8174e9b)

Attempted: tahoe-lafs

Partial log (click to expand)
```
===============================================================================
[SUCCESS!?!]
Reason: 'fails on certain linux flavors: see ticket #2834'

allmydata.test.test_magic_folder.MockTest.test_move_tree
-------------------------------------------------------------------------------
Ran 1241 tests in 763.383s

PASSED (skips=10, expectedFailures=4, unexpectedSuccesses=1, successes=1226)
/nix/store/2x9iqp2prq8hw1n5gw5bybpj0mng3y65-tahoe-lafs-1.12.1
```
