From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.outcome: 0.1.0 -> 1.0.0
Date: Wed, 24 Oct 2018 10:20:06 +0000
Message-ID: <48978.c432600478@nixpkgs.nixlore.dev>
In-Reply-To: <48978@nixpkgs.nixlore.dev>
References: <48978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48978#issuecomment-432600478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48978&attempt_id=b824cf85-8469-47ae-be1e-1cc5771b994b)

Attempted: python36Packages.trio

Partial log (click to expand)
```
trio/tests/test_testing.py ........................                      [ 85%]
trio/tests/test_threads.py .......................                       [ 90%]
trio/tests/test_timeouts.py ...                                          [ 91%]
trio/tests/test_util.py ..........................                       [ 97%]
trio/tests/test_wait_for_object.py ssss                                  [ 98%]
trio/tests/subprocess/test_unix_pipes.py ........                        [100%]

============ 429 passed, 10 skipped, 3 deselected in 15.07 seconds =============
pytestcachePhase
/nix/store/0vpzzzypbibjpmd06nfylb759lkzr8wq-python3.6-trio-0.7.0
```
