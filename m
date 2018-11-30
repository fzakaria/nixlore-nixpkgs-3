From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datrie: fix build
Date: Fri, 30 Nov 2018 04:33:00 +0000
Message-ID: <51250.c443087898@nixpkgs.nixlore.dev>
In-Reply-To: <51250@nixpkgs.nixlore.dev>
References: <51250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51250#issuecomment-443087898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51250&attempt_id=f325f839-7c2d-4c55-ad36-60ce20fcba96)

Attempted: python2Packages.datrie, python36Packages.datrie, python37Packages.datrie

Partial log (click to expand)
```
tests/test_random.py::test_contains
  /nix/store/dj1lc4wk3y95x4vkg3c22yrkfsz17k4m-python3.6-hypothesis-3.79.3/lib/python3.6/site-packages/hypothesis/internal/validation.py:151: HypothesisDeprecationWarning: You should remove the average_size argument, because it is deprecated and no longer has any effect.  Please open an issue if the default distribution of examples does not work for you.
    'You should remove the average_size argument, because it is '

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 38 passed, 1 warnings in 1.82 seconds =====================
pytestcachePhase
/nix/store/mdf9l1n0kffvaws1ddhda3sfih1w7dip-python2.7-datrie-0.7.1
/nix/store/6ikj72pgvcf9bvpa5hgmv4y45dkps3rg-python3.6-datrie-0.7.1
/nix/store/sjxmnxsi4ziqdi5d7d7c4wsnjqn6sais-python3.7-datrie-0.7.1
```
