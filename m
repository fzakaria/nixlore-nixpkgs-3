From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 26 Nov 2018 16:37:52 +0000
Message-ID: <44086.c441707278@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-441707278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44086&attempt_id=503b0e61-83f8-46a6-9b3e-9952d24ffaff)

Attempted: paperless

Partial log (click to expand)
```

tests/tests_cuneiform.py::TestContext::()::test_version
  source:36: DeprecationWarning: invalid escape sequence \w

-- Docs: https://docs.pytest.org/en/latest/warnings.html
========= 2 failed, 51 passed, 15 skipped, 2 warnings in 50.10 seconds =========
builder for '/nix/store/lbq7q8bdpygmgwv6jkrc6xi9gb5gxn2k-python3.6-pyocr-0.5.3.drv' failed with exit code 1
cannot build derivation '/nix/store/2ahpbiaci0a3qbrpmywa96fz69830nn1-python3-3.6.7-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dg0mf8in8y8ak4xw0881lq8a7295lpx9-paperless-2.6.0-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dg0mf8in8y8ak4xw0881lq8a7295lpx9-paperless-2.6.0-pre.drv' failed
```
