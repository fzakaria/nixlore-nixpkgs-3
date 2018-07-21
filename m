From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.plaid-python: 2.3.0 -> 2.3.3
Date: Sat, 21 Jul 2018 16:46:43 +0000
Message-ID: <43905.c406808989@nixpkgs.nixlore.dev>
In-Reply-To: <43905@nixpkgs.nixlore.dev>
References: <43905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43905#issuecomment-406808989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43905&attempt_id=566cb3b3-9fb9-4252-a793-c2396e5b66b5)

Attempted: python2Packages.plaid-python, python3Packages.plaid-python

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux2 -- Python 2.7.15, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/plaid-python-2.3.3, inifile:
collected 1 item

tests/unit/test_errors.py .                                              [100%]

=========================== 1 passed in 8.57 seconds ===========================
/nix/store/1q358fvk45rq9s9k0a3zyfnp0y5gjiam-python2.7-plaid-python-2.3.3
/nix/store/8fv82g5xymkw1v9kpsyx2mn10qzhx34r-python3.6-plaid-python-2.3.3
```
