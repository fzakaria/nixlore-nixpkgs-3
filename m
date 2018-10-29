From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hypothesis: 3.79.3 -> 3.81.0
Date: Mon, 29 Oct 2018 17:47:15 +0000
Message-ID: <49393.c434010285@nixpkgs.nixlore.dev>
In-Reply-To: <49393@nixpkgs.nixlore.dev>
References: <49393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49393#issuecomment-434010285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49393&attempt_id=e445f3be-9ce2-40a1-ba33-01dc725a14be)

Attempted: python2Packages.hypothesis, python3Packages.hypothesis, python2Packages.pytest, python3Packages.pytest

Partial log (click to expand)
```
2.71s call     hypothesis-python/tests/cover/test_simple_collections.py::test_dictionaries_of_fixed_length[7]
2.22s call     hypothesis-python/tests/cover/test_simple_collections.py::test_dictionaries_of_fixed_length[6]
2.17s call     hypothesis-python/tests/cover/test_simple_collections.py::test_sets_of_fixed_length[9]
2.14s call     hypothesis-python/tests/cover/test_composite.py::test_can_shrink_matrices_with_length_param
=================== 1751 passed, 6 skipped in 408.98 seconds ===================
pytestcachePhase
/nix/store/f30ny42s7xgpk7yiwnq9kydgk3xh31vw-python2.7-hypothesis-3.81.0
/nix/store/2fvk7r5s8gxwh2gbzvzbwbxbi9flavr0-python3.7-hypothesis-3.81.0
/nix/store/45gqzww20xm8qrcygh1nrglx6frcj5wv-python2.7-pytest-3.9.2
/nix/store/s79nshkadldnk3x18cj566lz6b484r40-python3.7-pytest-3.9.2
```
