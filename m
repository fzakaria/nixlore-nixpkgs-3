From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywbem: 0.10.0 -> 0.12.6
Date: Fri, 30 Nov 2018 00:20:54 +0000
Message-ID: <51253.c443043809@nixpkgs.nixlore.dev>
In-Reply-To: <51253@nixpkgs.nixlore.dev>
References: <51253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51253#issuecomment-443043809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51253&attempt_id=5c8d8fef-a2f5-4625-9346-8ae9a05279e7)

Attempted: pythonPackages.pywbem, python36Packages.pywbem

The following builds were skipped because they don't evaluate on aarch64-linux: python3Packages.pywbem

Partial log (click to expand)
```

testsuite/test_statistics.py:422
  /build/pywbem-0.12.6/testsuite/test_statistics.py:422: DeprecationWarning: invalid escape sequence \(
    'Statistics\(')  # pylint: disable=anomalous-backslash-in-string

-- Docs: https://docs.pytest.org/en/latest/warnings.html
============ 6841 passed, 165 skipped, 2 warnings in 88.50 seconds =============
pytestcachePhase
/nix/store/c572bm1iyv5ksvajh1x5s3fzzz8xsyvg-python2.7-pywbem-0.12.6
/nix/store/dhggnsa2chiwphbmivjvnncz11zkw6bv-python3.6-pywbem-0.12.6
```
