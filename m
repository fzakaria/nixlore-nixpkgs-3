From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.persistent: 4.4.2 -> 4.4.3
Date: Wed, 24 Oct 2018 10:43:39 +0000
Message-ID: <48988.c432606834@nixpkgs.nixlore.dev>
In-Reply-To: <48988@nixpkgs.nixlore.dev>
References: <48988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48988#issuecomment-432606834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48988&attempt_id=9df5c83a-02dc-4758-a05e-841a7a1b1201)

Attempted: python36Packages.persistent

Partial log (click to expand)
```
test___eq___w_rhs_gone_target_not_in_jar (persistent.tests.test_wref.WeakRefTests) ... ok
test___hash___w_target (persistent.tests.test_wref.WeakRefTests) ... ok
test___hash___wo_target (persistent.tests.test_wref.WeakRefTests) ... ok
test_ctor_target_w_jar (persistent.tests.test_wref.WeakRefTests) ... ok
test_ctor_target_wo_jar (persistent.tests.test_wref.WeakRefTests) ... ok

----------------------------------------------------------------------
Ran 526 tests in 0.209s

OK
```
