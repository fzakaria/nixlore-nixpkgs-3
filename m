From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.zope_deprecation: 4.1.2 -> 4.2.0
Date: Wed, 24 Oct 2018 03:17:04 +0000
Message-ID: <48930.c432497787@nixpkgs.nixlore.dev>
In-Reply-To: <48930@nixpkgs.nixlore.dev>
References: <48930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48930#issuecomment-432497787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48930&attempt_id=40547259-a51c-4e38-803f-9bc49720370c)

Attempted: python36Packages.zope_deprecation

Partial log (click to expand)
```
test_string_specifier (zope.deprecation.tests.Test_deprecated) ... ok
test_string_specifier_sys_modules_already_mutated (zope.deprecation.tests.Test_deprecated) ... ok
test_it (zope.deprecation.tests.Test_import_aliases) ... ok
test_unsupported_None (zope.deprecation.tests.Test_moved) ... ok
test_unsupported_not_None (zope.deprecation.tests.Test_moved) ... ok

----------------------------------------------------------------------
Ran 53 tests in 0.005s

OK
```
