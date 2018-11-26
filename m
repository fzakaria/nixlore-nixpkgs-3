From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 26 Nov 2018 16:26:19 +0000
Message-ID: <44086.c441702825@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-441702825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44086&attempt_id=e9bafb24-489b-4d6a-a09b-0e6469c1f13d)

Attempted: paperless

Partial log (click to expand)
```
tests/management/commands/shell_plus_tests/test_collision_resolver.py::CRTestCase::test_installed_bad_order_collision_resolver
  /build/source/tests/management/commands/shell_plus_tests/test_collision_resolver.py:160: DeprecationWarning: Please use assertRaisesRegex instead.
    with self.assertRaisesRegexp(AssertionError, "You must define APP_PRIORITIES in your resolver class!"):

-- Docs: https://docs.pytest.org/en/latest/warnings.html
============= 237 passed, 9 skipped, 39 warnings in 18.49 seconds ==============
pytestcachePhase
cannot build derivation '/nix/store/2ahpbiaci0a3qbrpmywa96fz69830nn1-python3-3.6.7-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dg0mf8in8y8ak4xw0881lq8a7295lpx9-paperless-2.6.0-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dg0mf8in8y8ak4xw0881lq8a7295lpx9-paperless-2.6.0-pre.drv' failed
```
