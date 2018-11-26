From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 26 Nov 2018 14:41:11 +0000
Message-ID: <44086.c441661498@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-441661498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44086&attempt_id=79a58d7e-dd94-4a5a-a124-fe68fddfd58e)

Attempted: paperless

Partial log (click to expand)
```
=============================== warnings summary ===============================
tests/tests_cuneiform.py::TestContext::()::test_version
  source:36: DeprecationWarning: invalid escape sequence \w

-- Docs: https://docs.pytest.org/en/latest/warnings.html
========= 2 failed, 51 passed, 15 skipped, 1 warnings in 50.52 seconds =========
builder for '/nix/store/skzvgnaq0yl16aws9j23h1hz9sqigmz8-python3.7-pyocr-0.5.3.drv' failed with exit code 1
cannot build derivation '/nix/store/0h7i7n5b43gadg9wnphp65f78x0lpm6q-python3-3.7.1-env.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/p55jyy54v7rkmnm3kd6jar5m45va93jp-paperless-2.6.0-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p55jyy54v7rkmnm3kd6jar5m45va93jp-paperless-2.6.0-pre.drv' failed
```
