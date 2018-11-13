From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security Update: pythonPackages.moinmoin: 1.9.9 -> 1.9.10
Date: Tue, 13 Nov 2018 13:12:36 +0000
Message-ID: <48589.c438260741@nixpkgs.nixlore.dev>
In-Reply-To: <48589@nixpkgs.nixlore.dev>
References: <48589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48589#issuecomment-438260741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48589&attempt_id=41e52b14-77c9-440b-8760-d14d73c0402c)

Attempted: python27Packages.moinmoin

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
pytestcachePhase
cannot link '/nix/store/.links/175xcigmq0y3gmfj9rki08ps89240rx7rmi0c42jixh79jjzivxg' to '/nix/store/w5cx940x1715qfmmx6zjzpw3a3843z23-python2.7-moinmoin-1.9.10/lib/python2.7/site-packages/MoinMoin/parser/text_python.pyc': No space left on device
cannot link '/nix/store/.links/0km1r7w2h4ksnk5krr6a252z7n6vc0hxa8v9kvh3lxhpjqwrfb7q' to '/nix/store/w5cx940x1715qfmmx6zjzpw3a3843z23-python2.7-moinmoin-1.9.10/lib/python2.7/site-packages/MoinMoin/web/static/htdocs/classic/img/moin-raw.png': No space left on device
cannot link '/nix/store/.links/0km1r7w2h4ksnk5krr6a252z7n6vc0hxa8v9kvh3lxhpjqwrfb7q' to '/nix/store/w5cx940x1715qfmmx6zjzpw3a3843z23-python2.7-moinmoin-1.9.10/lib/python2.7/site-packages/MoinMoin/web/static/htdocs/modern/img/moin-raw.png': No space left on device
cannot link '/nix/store/.links/0km1r7w2h4ksnk5krr6a252z7n6vc0hxa8v9kvh3lxhpjqwrfb7q' to '/nix/store/w5cx940x1715qfmmx6zjzpw3a3843z23-python2.7-moinmoin-1.9.10/lib/python2.7/site-packages/MoinMoin/web/static/htdocs/rightsidebar/img/moin-raw.png': No space left on device
```
