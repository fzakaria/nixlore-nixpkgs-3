From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyarrow: fix running tests on hydra
Date: Fri, 26 Oct 2018 03:16:40 +0000
Message-ID: <49130.c433273187@nixpkgs.nixlore.dev>
In-Reply-To: <49130@nixpkgs.nixlore.dev>
References: <49130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49130#issuecomment-433273187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49130&attempt_id=8baf1501-e215-4e5f-91fb-fe3f62edbb8c)

Attempted: python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```

pyarrow/tests/test_parquet.py::test_coerce_timestamps
  /nix/store/db90qrmip6s01fp8sd6chv1lmg68a4iw-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/dtypes/missing.py:431: FutureWarning: In the future, NAT != NAT will be True rather than False.
    if left_value != right_value:

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======= 1031 passed, 102 skipped, 5 xfailed, 3 warnings in 20.41 seconds =======
pytestcachePhase
/nix/store/axa0klbnbib98s9f2ddsg4g8vzqckzsr-python2.7-pyarrow-0.11.0
/nix/store/hvws4j5crs2jq4pm6cgfvs0p6j2ivy5x-python3.6-pyarrow-0.11.0
```
