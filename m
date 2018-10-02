From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trio: 0.6.0 -> 0.7.0
Date: Tue, 02 Oct 2018 10:51:36 +0000
Message-ID: <47638.c426230640@nixpkgs.nixlore.dev>
In-Reply-To: <47638@nixpkgs.nixlore.dev>
References: <47638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47638#issuecomment-426230640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47638&attempt_id=f1860724-069e-4a07-ab94-97cc976be566)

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

============= 430 passed, 9 skipped, 3 deselected in 22.58 seconds =============
/nix/store/lkbfrfdpffv0kqvbvhvf3n5rar35d4wp-python3.6-trio-0.7.0
```
