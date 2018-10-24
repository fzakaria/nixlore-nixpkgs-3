From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.persistent: 4.4.2 -> 4.4.3
Date: Wed, 24 Oct 2018 10:43:25 +0000
Message-ID: <48988.c432606774@nixpkgs.nixlore.dev>
In-Reply-To: <48988@nixpkgs.nixlore.dev>
References: <48988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48988#issuecomment-432606774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48988&attempt_id=4d26464d-6308-49dc-b6d3-1d87f819b3c3)

Attempted: python36Packages.persistent

Partial log (click to expand)
```
test_insert (persistent.tests.test_list.TestPList) ... ok
test_remove (persistent.tests.test_list.TestPList) ... ok
test_reverse (persistent.tests.test_list.TestPList) ... ok
test_setslice (persistent.tests.test_list.TestPList) ... ok
test_volatile_attributes_not_persisted (persistent.tests.test_list.TestPList) ... ok

----------------------------------------------------------------------
Ran 526 tests in 0.514s

OK
```
