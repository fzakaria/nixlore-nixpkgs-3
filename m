From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask-babel: 0.11.2 -> 0.12.2
Date: Fri, 26 Oct 2018 19:37:25 +0000
Message-ID: <49182.c433520581@nixpkgs.nixlore.dev>
In-Reply-To: <49182@nixpkgs.nixlore.dev>
References: <49182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49182#issuecomment-433520581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49182&attempt_id=ddbc5bb2-cb33-49ee-b1eb-11fca3175acb)

Attempted: python36Packages.flask-babel

Partial log (click to expand)
```
checking for references to /build in /nix/store/ib6jdnlmbqwyp6wxz2h5sw8f4558ccf1-python3.6-Flask-Babel-0.12.2...
running install tests
................/nix/store/1hgvzzyac1nka85zlinrad95q25amirg-python3.6-Babel-2.6.0/lib/python3.6/site-packages/babel/numbers.py:322: DeprecationWarning: Use babel.numbers.format_decimal() instead.
  warnings.warn('Use babel.numbers.format_decimal() instead.', DeprecationWarning)
.
----------------------------------------------------------------------
Ran 17 tests in 0.165s

OK
/nix/store/ib6jdnlmbqwyp6wxz2h5sw8f4558ccf1-python3.6-Flask-Babel-0.12.2
```
