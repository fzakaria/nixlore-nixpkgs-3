From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trio: 0.6.0 -> 0.7.0
Date: Tue, 02 Oct 2018 10:52:33 +0000
Message-ID: <47638.c426230855@nixpkgs.nixlore.dev>
In-Reply-To: <47638@nixpkgs.nixlore.dev>
References: <47638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47638#issuecomment-426230855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47638&attempt_id=71bf06a2-ad43-4450-9451-663ec775a31f)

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

============= 430 passed, 9 skipped, 3 deselected in 33.24 seconds =============
/nix/store/w9p4dfxbnijhhqzfish0d1in2niziyly-python3.6-trio-0.7.0
```
