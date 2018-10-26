From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyarrow: fix running tests on hydra
Date: Fri, 26 Oct 2018 03:19:37 +0000
Message-ID: <49130.c433273592@nixpkgs.nixlore.dev>
In-Reply-To: <49130@nixpkgs.nixlore.dev>
References: <49130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49130#issuecomment-433273592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49130&attempt_id=43e79784-cbad-4666-8186-0c202a5d4690)

Attempted: python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```

pyarrow/tests/test_parquet.py::test_coerce_timestamps
  /nix/store/2x3yfw2fyyp8gq52v0wa13p75lbwxqxd-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/dtypes/missing.py:431: FutureWarning: In the future, NAT != NAT will be True rather than False.
    if left_value != right_value:

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======= 1033 passed, 100 skipped, 5 xfailed, 3 warnings in 64.29 seconds =======
pytestcachePhase
/nix/store/xjglr04p853jbm1nhljhwv06qacrfzxh-python2.7-pyarrow-0.11.0
/nix/store/wiayndfdg722fvvmj27pi4kryixlb13j-python3.6-pyarrow-0.11.0
```
