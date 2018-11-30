From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datrie: fix build
Date: Fri, 30 Nov 2018 04:10:20 +0000
Message-ID: <51250.c443084692@nixpkgs.nixlore.dev>
In-Reply-To: <51250@nixpkgs.nixlore.dev>
References: <51250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51250#issuecomment-443084692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51250&attempt_id=685bbbc0-68fc-4f36-9480-6aebe9b3939e)

Attempted: python2Packages.datrie, python36Packages.datrie, python37Packages.datrie

Partial log (click to expand)
```
tests/test_random.py::test_contains
  /nix/store/hgsxghb3q8dk72ycfhvjq5y8w3pzznfm-python3.6-hypothesis-3.79.3/lib/python3.6/site-packages/hypothesis/internal/validation.py:151: HypothesisDeprecationWarning: You should remove the average_size argument, because it is deprecated and no longer has any effect.  Please open an issue if the default distribution of examples does not work for you.
    'You should remove the average_size argument, because it is '

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 38 passed, 1 warnings in 1.63 seconds =====================
pytestcachePhase
/nix/store/pi04sl5frv3xz3lhfnzx42ps1z79wl8m-python2.7-datrie-0.7.1
/nix/store/5qrpsypm8k9d0s76svphyzwch2g1pa59-python3.6-datrie-0.7.1
/nix/store/4jwq028bv9535337gwr5pi22zdhdwraj-python3.7-datrie-0.7.1
```
