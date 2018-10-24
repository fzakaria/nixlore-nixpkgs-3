From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.persistent: 4.4.2 -> 4.4.3
Date: Wed, 24 Oct 2018 10:43:58 +0000
Message-ID: <48988.c432606917@nixpkgs.nixlore.dev>
In-Reply-To: <48988@nixpkgs.nixlore.dev>
References: <48988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48988#issuecomment-432606917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48988&attempt_id=66f4db5e-0a33-4b96-85bd-b7ebdacfc03c)

Attempted: python36Packages.persistent

Partial log (click to expand)
```
test___repr___converts_legacy_container_attr (persistent.tests.test_mapping.PersistentMappingTests) ... ok
test_volatile_attributes_not_persisted (persistent.tests.test_mapping.PersistentMappingTests) ... ok
test___get___from_class (persistent.tests.test_mapping.Test_default) ... ok
test___get___from_instance (persistent.tests.test_mapping.Test_default) ... ok
test_PD_is_alias_to_PM (persistent.tests.test_mapping.Test_legacy_PersistentDict) ... ok

----------------------------------------------------------------------
Ran 526 tests in 0.267s

OK
```
