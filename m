From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.vcrpy: 1.13.0 -> 2.0.1
Date: Wed, 24 Oct 2018 06:34:23 +0000
Message-ID: <48958.c432530531@nixpkgs.nixlore.dev>
In-Reply-To: <48958@nixpkgs.nixlore.dev>
References: <48958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48958#issuecomment-432530531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48958&attempt_id=d8079b1d-71f6-4d77-a0bd-41581be0806f)

Attempted: python36Packages.vcrpy

Partial log (click to expand)
```
tests/unit/test_migration.py ...                                         [ 51%]
tests/unit/test_persist.py ....                                          [ 55%]
tests/unit/test_request.py ...........                                   [ 64%]
tests/unit/test_response.py ...                                          [ 67%]
tests/unit/test_serialize.py ...............                             [ 80%]
tests/unit/test_vcr.py ......................                            [100%]

=================== 114 passed, 2 deselected in 4.25 seconds ===================
pytestcachePhase
/nix/store/qcjglmxq2xr2wpgs6by1xgc87lshf22x-python3.6-vcrpy-2.0.1
```
