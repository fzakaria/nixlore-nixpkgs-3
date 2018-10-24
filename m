From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.vcrpy: 1.13.0 -> 2.0.1
Date: Wed, 24 Oct 2018 06:34:05 +0000
Message-ID: <48958.c432530464@nixpkgs.nixlore.dev>
In-Reply-To: <48958@nixpkgs.nixlore.dev>
References: <48958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48958#issuecomment-432530464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48958&attempt_id=6ff697d7-ca74-4e25-8206-1246e168f53e)

Attempted: python36Packages.vcrpy

Partial log (click to expand)
```
tests/unit/test_migration.py ...                                         [ 51%]
tests/unit/test_persist.py ....                                          [ 55%]
tests/unit/test_request.py ...........                                   [ 64%]
tests/unit/test_response.py ...                                          [ 67%]
tests/unit/test_serialize.py ...............                             [ 80%]
tests/unit/test_vcr.py ......................                            [100%]

=================== 114 passed, 2 deselected in 6.25 seconds ===================
pytestcachePhase
/nix/store/5hiy2s2lgqn6lymzaw4wg7nmxf9z05cw-python3.6-vcrpy-2.0.1
```
