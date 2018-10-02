From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trio: 0.6.0 -> 0.7.0
Date: Tue, 02 Oct 2018 10:51:49 +0000
Message-ID: <47638.c426230683@nixpkgs.nixlore.dev>
In-Reply-To: <47638@nixpkgs.nixlore.dev>
References: <47638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47638#issuecomment-426230683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47638&attempt_id=19fcbbb8-30f5-4805-bc84-d3a4dfda677a)

Attempted: python36Packages.trio

Partial log (click to expand)
```
trio/tests/test_sync.py .......................................          [ 79%]
trio/tests/test_testing.py ........................                      [ 85%]
trio/tests/test_threads.py .......................                       [ 90%]
trio/tests/test_timeouts.py ...                                          [ 91%]
trio/tests/test_util.py ..........................                       [ 97%]
trio/tests/test_wait_for_object.py ssss                                  [ 98%]
trio/tests/subprocess/test_unix_pipes.py ........                        [100%]

============ 429 passed, 10 skipped, 3 deselected in 14.62 seconds =============
/nix/store/ggrc7j7xd05s5qz4sr7xrv1qyrz7i1dv-python3.6-trio-0.7.0
```
