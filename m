From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: 1.2.1 -> 1.3.0
Date: Thu, 27 Sep 2018 12:25:25 +0000
Message-ID: <47420.c425071032@nixpkgs.nixlore.dev>
In-Reply-To: <47420@nixpkgs.nixlore.dev>
References: <47420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47420#issuecomment-425071032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47420&attempt_id=9819bf4c-d88b-426c-800b-1f932872151a)

Attempted: python2Packages.pynacl

Partial log (click to expand)
```
tests/test_utils.py ...                                                  [100%]

=============================== warnings summary ===============================
tests/test_bindings.py::test_pad_sizes
  /nix/store/51j0vblvw70j6hzqv3ha3ac6mi0brxqb-python2.7-hypothesis-3.66.2/lib/python2.7/site-packages/hypothesis/strategies.py:1012: HypothesisDeprecationWarning: You should remove the average_size argument, because it is deprecated and no longer has any effect.  Please open an issue if the default distribution of examples does not work for you.
    check_valid_sizes(min_size, average_size, max_size)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
============= 4611 passed, 7 skipped, 1 warnings in 191.16 seconds =============
/nix/store/pv27529njf0rvccadz5nf7556w7sald8-python2.7-pynacl-1.3.0
```
