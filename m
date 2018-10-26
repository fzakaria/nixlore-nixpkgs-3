From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask-babel: 0.11.2 -> 0.12.2
Date: Fri, 26 Oct 2018 19:37:38 +0000
Message-ID: <49182.c433520632@nixpkgs.nixlore.dev>
In-Reply-To: <49182@nixpkgs.nixlore.dev>
References: <49182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49182#issuecomment-433520632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49182&attempt_id=9f547bdd-9132-4f9a-805e-4329421af5dc)

Attempted: python36Packages.flask-babel

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/b77g5pbqz8mjs3vk2bxnbp823cdxsrcd-python3.6-Flask-Babel-0.12.2
running install tests
................/nix/store/d8681i4q3nfk3jk4n7gy994dqv23xan4-python3.6-Babel-2.6.0/lib/python3.6/site-packages/babel/numbers.py:322: DeprecationWarning: Use babel.numbers.format_decimal() instead.
  warnings.warn('Use babel.numbers.format_decimal() instead.', DeprecationWarning)
.
----------------------------------------------------------------------
Ran 17 tests in 0.132s

OK
/nix/store/b77g5pbqz8mjs3vk2bxnbp823cdxsrcd-python3.6-Flask-Babel-0.12.2
```
