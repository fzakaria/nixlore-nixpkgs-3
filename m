From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.persistent: fix build
Date: Sat, 08 Sep 2018 13:07:14 +0000
Message-ID: <46364.c419640863@nixpkgs.nixlore.dev>
In-Reply-To: <46364@nixpkgs.nixlore.dev>
References: <46364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46364#issuecomment-419640863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46364&attempt_id=65dc51dc-0aed-4bc0-97a3-2629add6d25d)

Attempted: python2.pkgs.persistent, python3.pkgs.persistent

Partial log (click to expand)
```
test___repr___converts_legacy_container_attr (persistent.tests.test_mapping.PersistentMappingTests) ... ok
test_volatile_attributes_not_persisted (persistent.tests.test_mapping.PersistentMappingTests) ... ok
test___get___from_class (persistent.tests.test_mapping.Test_default) ... ok
test___get___from_instance (persistent.tests.test_mapping.Test_default) ... ok
test_PD_is_alias_to_PM (persistent.tests.test_mapping.Test_legacy_PersistentDict) ... ok

----------------------------------------------------------------------
Ran 524 tests in 0.268s

OK
```
