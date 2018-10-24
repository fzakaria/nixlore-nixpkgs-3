From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_hijack: 2.1.5 -> 2.1.9
Date: Wed, 24 Oct 2018 16:21:25 +0000
Message-ID: <49040.c432726823@nixpkgs.nixlore.dev>
In-Reply-To: <49040@nixpkgs.nixlore.dev>
References: <49040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49040#issuecomment-432726823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49040&attempt_id=c9a05cad-bcaf-4d79-a1df-869a196b1e37)

Attempted: python36Packages.django_hijack

Partial log (click to expand)
```
test_custom_decorator (hijack.tests.test_hijack_url_settings.CustomDecoratorHijackTestCase) ... SKIP: Skipping test cases for settings-dependent urls/decorators which need to be run separately

----------------------------------------------------------------------
Ran 34 tests in 4.118s

OK (SKIP=2)
 OK
Destroying test database for alias 'default' ('file:memorydb_default?mode=memory&cache=shared')...
/private/tmp/nix-build-python3.6-django-hijack-2.1.9.drv-0/source
/nix/store/s5zbc3b012krmk31nm0k21qynqzl1qk9-python3.6-django-hijack-2.1.9
```
