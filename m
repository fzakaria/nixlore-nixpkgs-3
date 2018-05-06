From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scrapy: enable darwin build
Date: Sun, 06 May 2018 10:23:35 +0000
Message-ID: <40021.c386869081@nixpkgs.nixlore.dev>
In-Reply-To: <40021@nixpkgs.nixlore.dev>
References: <40021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40021#issuecomment-386869081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40021&attempt_id=bc0beba1-9227-4dff-861d-2fefd36be9db)

Attempted: pythonPackages.scrapy

Partial log (click to expand)
```
  /private/tmp/nix-build-python2.7-Scrapy-1.5.0.drv-0/Scrapy-1.5.0/tests/test_utils_python.py:176: ScrapyDeprecationWarning: Call to deprecated function stringify_dict.
    d2 = stringify_dict(d)

tests/test_utils_python.py::UtilsPythonTestCase::test_stringify_dict_tuples
  /private/tmp/nix-build-python2.7-Scrapy-1.5.0.drv-0/Scrapy-1.5.0/tests/test_utils_python.py:167: ScrapyDeprecationWarning: Call to deprecated function stringify_dict.
    d2 = stringify_dict(tuples, keys_only=False)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 1502 passed, 10 skipped, 13 xfailed, 32 warnings in 335.05 seconds ======
/nix/store/1h4xwddwmrxp2i9aaiwqcsqy9z7hjvs7-python2.7-Scrapy-1.5.0
```
