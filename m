From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.zope_deprecation: 4.1.2 -> 4.2.0
Date: Wed, 24 Oct 2018 03:04:47 +0000
Message-ID: <48930.c432495832@nixpkgs.nixlore.dev>
In-Reply-To: <48930@nixpkgs.nixlore.dev>
References: <48930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48930#issuecomment-432495832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48930&attempt_id=4d85865a-d2dc-47bf-a6c8-85a52fdeaa8e)

Attempted: python36Packages.zope_deprecation

Partial log (click to expand)
```
test_string_specifier_sys_modules_already_mutated (zope.deprecation.tests.Test_deprecated) ... ok
test_it (zope.deprecation.tests.Test_import_aliases) ... ok
test_unsupported_None (zope.deprecation.tests.Test_moved) ... ok
test_unsupported_not_None (zope.deprecation.tests.Test_moved) ... ok

----------------------------------------------------------------------
Ran 53 tests in 0.009s

OK
/nix/store/x7rm347d7sfi7gzk6iggbirmnpb9nymd-python3.6-zope.deprecation-4.2.0
```
