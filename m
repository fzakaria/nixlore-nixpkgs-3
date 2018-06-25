From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.plaid-python: init at 2.3.0
Date: Mon, 25 Jun 2018 07:21:09 +0000
Message-ID: <42530.c399856376@nixpkgs.nixlore.dev>
In-Reply-To: <42530@nixpkgs.nixlore.dev>
References: <42530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42530#issuecomment-399856376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42530&attempt_id=00adf0d4-ca80-404a-8a4d-e76101433b04)

Attempted: python3Packages.plaid-python

Partial log (click to expand)
```
running install tests
============================= test session starts ==============================
platform darwin -- Python 3.6.5, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /private/tmp/nix-build-python3.6-plaid-python-2.3.0.drv-0/plaid-python-2.3.0, inifile:
collected 1 item

tests/unit/test_errors.py .                                              [100%]

=========================== 1 passed in 0.44 seconds ===========================
/nix/store/7v4wbx1dsd38pq3vqyivfr3xjq07680a-python3.6-plaid-python-2.3.0
```
