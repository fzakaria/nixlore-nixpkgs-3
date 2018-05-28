From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Mon, 28 May 2018 12:46:45 +0000
Message-ID: <40395.c392518071@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-392518071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40395&attempt_id=5236606e-a9bb-4caf-9411-aad433ef9974)

Attempted: python2.pkgs.IBMQuantumExperience, python2.pkgs.qiskit, python3.pkgs.IBMQuantumExperience, python3.pkgs.qiskit, python3.pkgs.qasm2image

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.qasm2image

Partial log (click to expand)
```
../scipy/spatial/tests/test_distance.py::TestPdist::test_pdist_seuclidean_iris_nonC <- ../../../../nix/store/sbsywkd5hqnj40pzjwwiij6pv4ianjwx-python3.6-scipy-1.0.1/lib/python3.6/site-packages/scipy/spatial/tests/test_distance.py PASSED [ 82%]
../scipy/spatial/tests/test_distance.py::TestPdist::test_pdist_cosine_random <- ../../../../nix/store/sbsywkd5hqnj40pzjwwiij6pv4ianjwx-python3.6-scipy-1.0.1/lib/python3.6/site-packages/scipy/spatial/tests/test_distance.py PASSED [ 82%]
../scipy/spatial/tests/test_distance.py::TestPdist::test_pdist_cosine_random_float32 <- ../../../../nix/store/sbsywkd5hqnj40pzjwwiij6pv4ianjwx-python3.6-scipy-1.0.1/lib/python3.6/site-packages/scipy/spatial/tests/test_distance.py PASSED [ 82%]
../scipy/spatial/tests/test_distance.py::TestPdist::test_pdist_cosine_random_nonC <- ../../../../nix/store/sbsywkd5hqnj40pzjwwiij6pv4ianjwx-python3.6-scipy-1.0.1/lib/python3.6/site-packages/scipy/spatial/tests/test_distance.py PASSED [ 82%]
../scipy/spatial/tests/test_distance.py::TestPdist::test_pdist_cosine_iris <- ../../../../nix/store/sbsywkd5hqnj40pzjwwiij6pv4ianjwx-python3.6-scipy-1.0.1/lib/python3.6/site-packages/scipy/spatial/tests/test_distance.py PASSED [ 82%]
../scipy/spatial/tests/test_distance.py::TestPdist::test_pdist_cosine_iris_float32 <- ../../../../nix/store/sbsywkd5hqnj40pzjwwiij6pv4ianjwx-python3.6-scipy-1.0.1/lib/python3.6/site-packages/scipy/spatial/tests/test_distance.py PASSED [ 82%]
building of '/nix/store/kcjh788iqcbgsck20yxyr3l0qpl77i5y-python3.6-scipy-1.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/x85f5n956v1dhm1gglg1dpxnavkcrnia-python3.6-qiskit-0.4.15.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f0f62bf11y4ihgmczg1nrkisfp8ra16p-python3.6-qasm2image-0.5.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/762bryv0i8vqp7p5s5vzbfhckl1w12rq-python2.7-qiskit-0.4.15.drv', '/nix/store/f0f62bf11y4ihgmczg1nrkisfp8ra16p-python3.6-qasm2image-0.5.0.drv', '/nix/store/x85f5n956v1dhm1gglg1dpxnavkcrnia-python3.6-qiskit-0.4.15.drv' failed
```
