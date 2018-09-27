From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: 1.2.1 -> 1.3.0
Date: Thu, 27 Sep 2018 12:22:57 +0000
Message-ID: <47420.c425070349@nixpkgs.nixlore.dev>
In-Reply-To: <47420@nixpkgs.nixlore.dev>
References: <47420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47420#issuecomment-425070349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47420&attempt_id=78b68d75-61f8-4d0d-991d-e2d50fdbe81e)

Attempted: python2Packages.pynacl

Partial log (click to expand)
```
tests/test_utils.py ...                                                  [100%]

=============================== warnings summary ===============================
tests/test_bindings.py::test_pad_sizes
  /nix/store/xnxcilypn34595yb3sgw0n43pqw62qr2-python2.7-hypothesis-3.66.2/lib/python2.7/site-packages/hypothesis/strategies.py:1012: HypothesisDeprecationWarning: You should remove the average_size argument, because it is deprecated and no longer has any effect.  Please open an issue if the default distribution of examples does not work for you.
    check_valid_sizes(min_size, average_size, max_size)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
============= 4611 passed, 7 skipped, 1 warnings in 32.17 seconds ==============
/nix/store/a19fqsydz2qvxc71hgd6vj76asaxkgs9-python2.7-pynacl-1.3.0
```
