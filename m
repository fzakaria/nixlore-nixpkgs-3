From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Wed, 26 Sep 2018 23:02:27 +0000
Message-ID: <46852.c424897388@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-424897388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=9e3bf6d3-f760-4040-97e9-82ec28c5d5dd)

Attempted: pythonPackages.sqlalchemy, python3Packages.sqlalchemy

Partial log (click to expand)
```
cannot build derivation '/nix/store/ff9az73wl690p4in22lp0si9jd4ii20p-python2.7-funcsigs-1.0.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/va6dcqsgssdyipjc1yrhc2700icv2bnc-python3.6-funcsigs-1.0.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vqaff40sqvqznjcg8ld43k5hf6yjfr1i-python2.7-mock-2.0.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/9qh0f3sl76kv44bp3shmdv720jmj7a10-python3.6-mock-2.0.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/qazrw3vjbq1551xzxw26spvfjy557z95-python2.7-pathlib2-2.3.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/4xrzis97qkhkzy6jap65angl8kvw8zbi-python3.6-pytest-3.7.4.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/7i7hj862vn5i6pdzba9s32mpz17fjakw-python2.7-pytest-3.7.4.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/97za44djsbh7awas8dgav8g71m94mr2y-python3.6-SQLAlchemy-1.2.11.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/ar02xyk6blc91wsbb1wbr1j310z5n044-python2.7-SQLAlchemy-1.2.11.drv': 10 dependencies couldn't be built
error: build of '/nix/store/97za44djsbh7awas8dgav8g71m94mr2y-python3.6-SQLAlchemy-1.2.11.drv', '/nix/store/ar02xyk6blc91wsbb1wbr1j310z5n044-python2.7-SQLAlchemy-1.2.11.drv' failed
```
