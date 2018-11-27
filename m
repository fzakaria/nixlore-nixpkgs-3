From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 27 Nov 2018 18:18:00 +0000
Message-ID: <44086.c442162584@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-442162584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44086&attempt_id=cb38b63e-1606-4080-bb8c-36eaeb667370)

Attempted: paperless

Partial log (click to expand)
```

tests/tests_cuneiform.py::TestContext::()::test_version
  source:36: DeprecationWarning: invalid escape sequence \w

-- Docs: https://docs.pytest.org/en/latest/warnings.html
========= 2 failed, 51 passed, 15 skipped, 2 warnings in 57.65 seconds =========
builder for '/nix/store/lbq7q8bdpygmgwv6jkrc6xi9gb5gxn2k-python3.6-pyocr-0.5.3.drv' failed with exit code 1
cannot build derivation '/nix/store/0i2lq6ff2v4nsqrv9lacrwyav6g88s0p-python3-3.6.7-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dmvaakpldmc4x2bydjrfny7b20pyff9c-paperless-2.6.0-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dmvaakpldmc4x2bydjrfny7b20pyff9c-paperless-2.6.0-pre.drv' failed
```
