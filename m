From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.zope_deprecation: 4.1.2 -> 4.2.0
Date: Wed, 24 Oct 2018 03:05:00 +0000
Message-ID: <48930.c432495872@nixpkgs.nixlore.dev>
In-Reply-To: <48930@nixpkgs.nixlore.dev>
References: <48930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48930#issuecomment-432495872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48930&attempt_id=4e9ce9c7-5468-436c-8b1e-771d83bc5c03)

Attempted: python36Packages.zope_deprecation

Partial log (click to expand)
```
test_string_specifier_sys_modules_already_mutated (zope.deprecation.tests.Test_deprecated) ... ok
test_it (zope.deprecation.tests.Test_import_aliases) ... ok
test_unsupported_None (zope.deprecation.tests.Test_moved) ... ok
test_unsupported_not_None (zope.deprecation.tests.Test_moved) ... ok

----------------------------------------------------------------------
Ran 53 tests in 0.017s

OK
/nix/store/w9p8z22id2v5dlan7wrb3bl0cwc6pfcq-python3.6-zope.deprecation-4.2.0
```
