From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.outcome: 0.1.0 -> 1.0.0
Date: Wed, 24 Oct 2018 10:20:00 +0000
Message-ID: <48978.c432600439@nixpkgs.nixlore.dev>
In-Reply-To: <48978@nixpkgs.nixlore.dev>
References: <48978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48978#issuecomment-432600439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48978&attempt_id=f1fcd710-f481-4dc6-91f2-9ae6a1dff0b1)

Attempted: python36Packages.trio

Partial log (click to expand)
```
trio/tests/test_testing.py ........................                      [ 85%]
trio/tests/test_threads.py .......................                       [ 90%]
trio/tests/test_timeouts.py ...                                          [ 91%]
trio/tests/test_util.py ..........................                       [ 97%]
trio/tests/test_wait_for_object.py ssss                                  [ 98%]
trio/tests/subprocess/test_unix_pipes.py ........                        [100%]

============= 430 passed, 9 skipped, 3 deselected in 21.95 seconds =============
pytestcachePhase
/nix/store/p6sq0w84dcgkkgiv3yxch0x2a6angqdp-python3.6-trio-0.7.0
```
