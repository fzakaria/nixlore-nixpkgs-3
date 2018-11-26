From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Mon, 26 Nov 2018 20:43:59 +0000
Message-ID: <51080.c441791106@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-441791106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=a52d1920-86d4-4348-9ec9-543c1b832fa5)

Attempted: python36Packages.uarray

Partial log (click to expand)
```
    all_replaced = list(replace_scan(wrapped_expr))

uarray/optimize_test.py::test_reshape[arr2-new_shape2]
  /build/uarray-0.4/uarray/optimize.py:45: DeprecationWarning: generator 'replace_scan' raised StopIteration
    all_replaced = list(replace_scan(wrapped_expr))

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=================== 97 passed, 10 warnings in 82.42 seconds ====================
pytestcachePhase
/nix/store/ras283hprzrb3sjyj0x0k7xzxnv2fax9-python3.6-uarray-0.4
```
