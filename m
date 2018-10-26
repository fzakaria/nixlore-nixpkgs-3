From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask-babel: 0.11.2 -> 0.12.2
Date: Fri, 26 Oct 2018 19:37:26 +0000
Message-ID: <49182.c433520584@nixpkgs.nixlore.dev>
In-Reply-To: <49182@nixpkgs.nixlore.dev>
References: <49182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49182#issuecomment-433520584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49182&attempt_id=b4390ca7-dad2-473e-af0b-9b775d20cdab)

Attempted: python36Packages.flask-babel

Partial log (click to expand)
```
checking for references to /build in /nix/store/dacdzwqi9l15c7q9913p8gzx514nigkk-python3.6-Flask-Babel-0.12.2...
running install tests
................/nix/store/869hdgkhdqlg04w0gfxyfs29gxhn1jbw-python3.6-Babel-2.6.0/lib/python3.6/site-packages/babel/numbers.py:322: DeprecationWarning: Use babel.numbers.format_decimal() instead.
  warnings.warn('Use babel.numbers.format_decimal() instead.', DeprecationWarning)
.
----------------------------------------------------------------------
Ran 17 tests in 0.158s

OK
/nix/store/dacdzwqi9l15c7q9913p8gzx514nigkk-python3.6-Flask-Babel-0.12.2
```
