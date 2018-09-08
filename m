From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.persistent: fix build
Date: Sat, 08 Sep 2018 13:07:47 +0000
Message-ID: <46364.c419640895@nixpkgs.nixlore.dev>
In-Reply-To: <46364@nixpkgs.nixlore.dev>
References: <46364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46364#issuecomment-419640895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46364&attempt_id=9681b59b-cbaa-4673-ab72-7d3bdc24b2d0)

Attempted: python2.pkgs.persistent, python3.pkgs.persistent

Partial log (click to expand)
```
test_insert (persistent.tests.test_list.TestPList) ... ok
test_remove (persistent.tests.test_list.TestPList) ... ok
test_reverse (persistent.tests.test_list.TestPList) ... ok
test_setslice (persistent.tests.test_list.TestPList) ... ok
test_volatile_attributes_not_persisted (persistent.tests.test_list.TestPList) ... ok

----------------------------------------------------------------------
Ran 524 tests in 1.257s

OK
```
