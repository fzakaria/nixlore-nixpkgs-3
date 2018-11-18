From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.transaction: 2.3.0 -> 2.4.0
Date: Sun, 18 Nov 2018 13:56:39 +0000
Message-ID: <50586.c439694710@nixpkgs.nixlore.dev>
In-Reply-To: <50586@nixpkgs.nixlore.dev>
References: <50586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50586#issuecomment-439694710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50586&attempt_id=70956eb2-54ac-4f36-8523-6ee7ccb1b99b)

Attempted: python36Packages.transaction

Partial log (click to expand)
```
test_contains (transaction.tests.test_weakset.WeakSetTests) ... ok
test_len (transaction.tests.test_weakset.WeakSetTests) ... ok
test_map (transaction.tests.test_weakset.WeakSetTests) ... ok
test_map_w_gced_element (transaction.tests.test_weakset.WeakSetTests) ... ok
test_remove (transaction.tests.test_weakset.WeakSetTests) ... ok

----------------------------------------------------------------------
Ran 194 tests in 0.064s

OK
```
