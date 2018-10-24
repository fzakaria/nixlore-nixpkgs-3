From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_hijack: 2.1.5 -> 2.1.9
Date: Wed, 24 Oct 2018 16:21:26 +0000
Message-ID: <49040.c432726828@nixpkgs.nixlore.dev>
In-Reply-To: <49040@nixpkgs.nixlore.dev>
References: <49040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49040#issuecomment-432726828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49040&attempt_id=eecf8f59-1520-470a-a998-c0e735fe1ede)

Attempted: python36Packages.django_hijack

Partial log (click to expand)
```
test_custom_decorator (hijack.tests.test_hijack_url_settings.CustomDecoratorHijackTestCase) ... SKIP: Skipping test cases for settings-dependent urls/decorators which need to be run separately

----------------------------------------------------------------------
Ran 34 tests in 3.373s

OK (SKIP=2)
 OK
Destroying test database for alias 'default' ('file:memorydb_default?mode=memory&cache=shared')...
/build/source
/nix/store/d3a3qxq6wnzflcm05mfddqi2v7pk52ml-python3.6-django-hijack-2.1.9
```
