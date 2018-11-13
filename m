From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scikitlearn: 0.19.2 -> 0.20.0
Date: Tue, 13 Nov 2018 00:01:16 +0000
Message-ID: <50266.c438076837@nixpkgs.nixlore.dev>
In-Reply-To: <50266@nixpkgs.nixlore.dev>
References: <50266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50266#issuecomment-438076837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50266&attempt_id=aee3d033-227f-4b4a-97ab-fbafa794b941)

Attempted: python27Packages.scikitlearn, python36Packages.scikitlearn

Partial log (click to expand)
```
  /nix/store/zpn0d1gizyrr66dgmx7c5wm5sh3b6x0d-python2.7-scikit-learn-0.20.0/lib/python2.7/site-packages/sklearn/utils/random.py:191: RuntimeWarning: invalid value encountered in true_divide
    np.sum(class_probability_nz))

sklearn/utils/tests/test_validation.py::test_as_float_array_nan[X1]
  /nix/store/sk8pfrw51m3586zwzzqxqjvpi4zhhshh-python2.7-scipy-1.1.0/lib/python2.7/site-packages/scipy/sparse/compressed.py:746: SparseEfficiencyWarning: Changing the sparsity structure of a csr_matrix is expensive. lil_matrix is more efficient.
    SparseEfficiencyWarning)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 9912 passed, 109 skipped, 1 deselected, 1 xfailed, 175 warnings in 1386.22 seconds
pytestcachePhase
```
