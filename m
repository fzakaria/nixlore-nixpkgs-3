From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scikitlearn: 0.19.2 -> 0.20.0
Date: Tue, 13 Nov 2018 13:44:13 +0000
Message-ID: <50266.c438270230@nixpkgs.nixlore.dev>
In-Reply-To: <50266@nixpkgs.nixlore.dev>
References: <50266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50266#issuecomment-438270230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50266&attempt_id=d844fee5-6f73-4e5e-87fb-14fadf708034)

Attempted: python27Packages.scikitlearn, python36Packages.scikitlearn

Partial log (click to expand)
```
  /nix/store/z8gm32jimb1348n3qrgpxglmk3rn634s-python3.6-scipy-1.1.0/lib/python3.6/site-packages/scipy/sparse/compressed.py:746: SparseEfficiencyWarning: Changing the sparsity structure of a csr_matrix is expensive. lil_matrix is more efficient.
    SparseEfficiencyWarning)

sklearn/utils/tests/test_validation.py::test_check_array_force_all_finiteinvalid[csr_matrix-nan-1-Input contains NaN, infinity]
  /nix/store/z8gm32jimb1348n3qrgpxglmk3rn634s-python3.6-scipy-1.1.0/lib/python3.6/site-packages/scipy/sparse/compressed.py:746: SparseEfficiencyWarning: Changing the sparsity structure of a csr_matrix is expensive. lil_matrix is more efficient.
    SparseEfficiencyWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 9914 passed, 107 skipped, 1 deselected, 1 xfailed, 948 warnings in 379.21 seconds
pytestcachePhase
```
