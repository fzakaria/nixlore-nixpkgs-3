From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Mon, 26 Nov 2018 20:44:38 +0000
Message-ID: <51080.c441791319@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-441791319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=e3842bd6-85eb-492f-9a54-e16ff65b4e59)

Attempted: python36Packages.uarray

Partial log (click to expand)
```
    all_replaced = list(replace_scan(wrapped_expr))

uarray/optimize_test.py::test_reshape[arr2-new_shape2]
  /build/uarray-0.4/uarray/optimize.py:45: DeprecationWarning: generator 'replace_scan' raised StopIteration
    all_replaced = list(replace_scan(wrapped_expr))

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=================== 97 passed, 10 warnings in 53.11 seconds ====================
pytestcachePhase
/nix/store/28p5hpp61zn2l2ax7ypppa6qwvbzlkm5-python3.6-uarray-0.4
```
