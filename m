From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datrie: fix build
Date: Fri, 30 Nov 2018 04:44:44 +0000
Message-ID: <51250.c443089640@nixpkgs.nixlore.dev>
In-Reply-To: <51250@nixpkgs.nixlore.dev>
References: <51250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51250#issuecomment-443089640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51250&attempt_id=374465b2-9a2e-4963-9130-de3811fc11e7)

Attempted: python2Packages.datrie, python36Packages.datrie, python37Packages.datrie

Partial log (click to expand)
```
tests/test_random.py::test_contains
  /nix/store/swssc4mzrh1an2y7n7c768ps00f42r19-python3.6-hypothesis-3.79.3/lib/python3.6/site-packages/hypothesis/internal/validation.py:151: HypothesisDeprecationWarning: You should remove the average_size argument, because it is deprecated and no longer has any effect.  Please open an issue if the default distribution of examples does not work for you.
    'You should remove the average_size argument, because it is '

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 38 passed, 1 warnings in 3.35 seconds =====================
pytestcachePhase
/nix/store/3scb978wx6qynppxfh0zqagl3abjak6r-python2.7-datrie-0.7.1
/nix/store/07zm533sd3a45apnfsv75c9vj4m9b85a-python3.6-datrie-0.7.1
/nix/store/sha323kxbbm693yg6b8gksi6rl34zsmc-python3.7-datrie-0.7.1
```
