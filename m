From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tahoe-lafs: install documentation, run tests
Date: Fri, 30 Mar 2018 07:29:29 +0000
Message-ID: <38110.c377466048@nixpkgs.nixlore.dev>
In-Reply-To: <38110@nixpkgs.nixlore.dev>
References: <38110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38110#issuecomment-377466048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38110&attempt_id=28831898-b348-4152-9d44-e405ec35760d)

Attempted: tahoe-lafs

Partial log (click to expand)
```
===============================================================================
[SUCCESS!?!]
Reason: 'fails on certain linux flavors: see ticket #2834'

allmydata.test.test_magic_folder.MockTest.test_move_tree
-------------------------------------------------------------------------------
Ran 1241 tests in 1085.215s

PASSED (skips=10, expectedFailures=4, unexpectedSuccesses=1, successes=1226)
/nix/store/fwv7z4g3i5l75c5iqqxigi43vfmjxw9z-tahoe-lafs-1.12.1
```
