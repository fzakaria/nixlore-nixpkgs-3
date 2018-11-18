From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.transaction: 2.3.0 -> 2.4.0
Date: Sun, 18 Nov 2018 22:44:01 +0000
Message-ID: <50586.c439732786@nixpkgs.nixlore.dev>
In-Reply-To: <50586@nixpkgs.nixlore.dev>
References: <50586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50586#issuecomment-439732786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50586&attempt_id=6f029628-6b8c-4d96-b7b2-63db91f315a0)

Attempted: python2Packages.BTrees, python3Packages.BTrees

Partial log (click to expand)
```
test_ctor_explict (BTrees.tests.test_Length.LengthTestCase) ... ok
test_lp_516653 (BTrees.tests.test_Length.LengthTestCase) ... ok
test_set (BTrees.tests.test_Length.LengthTestCase) ... ok

----------------------------------------------------------------------
Ran 4257 tests in 183.387s

OK (skipped=247)
/nix/store/g35yhcxrr6z9zi5zipw6n3sj3gw4jkj2-python2.7-BTrees-4.5.1
/nix/store/8h3mhji1qh315a7407a43fikvvx92ck5-python3.6-BTrees-4.5.1
```
