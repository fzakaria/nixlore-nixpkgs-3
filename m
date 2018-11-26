From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 26 Nov 2018 17:43:41 +0000
Message-ID: <44086.c441730626@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-441730626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44086&attempt_id=4639b820-dc6e-41e5-8337-749f94582597)

Attempted: paperless

Partial log (click to expand)
```

tests/tests_cuneiform.py::TestContext::()::test_version
  source:36: DeprecationWarning: invalid escape sequence \w

-- Docs: https://docs.pytest.org/en/latest/warnings.html
========= 2 failed, 51 passed, 15 skipped, 2 warnings in 69.41 seconds =========
builder for '/nix/store/lbq7q8bdpygmgwv6jkrc6xi9gb5gxn2k-python3.6-pyocr-0.5.3.drv' failed with exit code 1
cannot build derivation '/nix/store/f8snvsf5lljadjj2j80lwskh3wppvhqg-python3-3.6.7-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1m4iskz0q3wav0j625kvdqdiznkx8nqn-paperless-2.6.0-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1m4iskz0q3wav0j625kvdqdiznkx8nqn-paperless-2.6.0-pre.drv' failed
```
