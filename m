From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scikitlearn: 0.19.2 -> 0.20.0
Date: Mon, 12 Nov 2018 23:50:04 +0000
Message-ID: <50266.c438074460@nixpkgs.nixlore.dev>
In-Reply-To: <50266@nixpkgs.nixlore.dev>
References: <50266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50266#issuecomment-438074460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50266&attempt_id=66fd5ef2-6397-4e49-913b-7c54f3ad1c18)

Attempted: python27Packages.scikitlearn, python36Packages.scikitlearn

Partial log (click to expand)
```
    np.sum(class_probability_nz))

sklearn/utils/tests/test_validation.py::test_as_float_array_nan[X1]
  /nix/store/ykbc8jhy5dcsjxk2i780jn4gcypjxqr9-python2.7-scipy-1.1.0/lib/python2.7/site-packages/scipy/sparse/compressed.py:746: SparseEfficiencyWarning: Changing the sparsity structure of a csr_matrix is expensive. lil_matrix is more efficient.
    SparseEfficiencyWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 3 failed, 9909 passed, 109 skipped, 1 deselected, 1 xfailed, 174 warnings in 868.84 seconds
builder for '/nix/store/vqmilya8y4bm7li7q8dran5bd6vrps6g-python2.7-scikit-learn-0.20.0.drv' failed with exit code 1
error: build of '/nix/store/cr84z1cqjsdxwkyab6pk5lnmxdfk9gds-python3.6-scikit-learn-0.20.0.drv', '/nix/store/vqmilya8y4bm7li7q8dran5bd6vrps6g-python2.7-scikit-learn-0.20.0.drv' failed
```
