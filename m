From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.transaction: 2.2.1 -> 2.3.0
Date: Wed, 24 Oct 2018 05:22:44 +0000
Message-ID: <48946.c432516816@nixpkgs.nixlore.dev>
In-Reply-To: <48946@nixpkgs.nixlore.dev>
References: <48946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48946#issuecomment-432516816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48946&attempt_id=65eafb80-926e-4829-a8f7-590432a83ea7)

Attempted: python36Packages.transaction

Partial log (click to expand)
```
test_contains (transaction.tests.test_weakset.WeakSetTests) ... ok
test_len (transaction.tests.test_weakset.WeakSetTests) ... ok
test_map (transaction.tests.test_weakset.WeakSetTests) ... ok
test_map_w_gced_element (transaction.tests.test_weakset.WeakSetTests) ... ok
test_remove (transaction.tests.test_weakset.WeakSetTests) ... ok

----------------------------------------------------------------------
Ran 189 tests in 0.058s

OK
```
