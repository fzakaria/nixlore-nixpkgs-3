From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.plaid-python: init at 2.3.0
Date: Mon, 25 Jun 2018 07:20:34 +0000
Message-ID: <42530.c399856221@nixpkgs.nixlore.dev>
In-Reply-To: <42530@nixpkgs.nixlore.dev>
References: <42530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42530#issuecomment-399856221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42530&attempt_id=13337e9a-3ca3-45b3-b606-3eb651961bfd)

Attempted: python3Packages.plaid-python

Partial log (click to expand)
```
running install tests
============================= test session starts ==============================
platform linux -- Python 3.6.5, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/plaid-python-2.3.0, inifile:
collected 1 item

tests/unit/test_errors.py .                                              [100%]

=========================== 1 passed in 1.15 seconds ===========================
/nix/store/542p5hx12pqnxx2wv96cvcynpcsvnq5x-python3.6-plaid-python-2.3.0
```
