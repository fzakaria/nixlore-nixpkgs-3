From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pythonPackages.outcome, pythonPackages.trio
Date: Fri, 11 May 2018 18:30:03 +0000
Message-ID: <40191.c388448116@nixpkgs.nixlore.dev>
In-Reply-To: <40191@nixpkgs.nixlore.dev>
References: <40191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40191#issuecomment-388448116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40191&attempt_id=53330999-b72c-4255-9742-e24670fb7ab3)

Attempted: python3.pkgs.trio

Partial log (click to expand)
```
trio/tests/test_socket.py ......s................                        [ 67%]
trio/tests/test_ssl.py ............................                      [ 74%]
trio/tests/test_sync.py .................................                [ 82%]
trio/tests/test_testing.py ........................                      [ 87%]
trio/tests/test_threads.py .......................                       [ 93%]
trio/tests/test_timeouts.py ...                                          [ 93%]
trio/tests/test_util.py ..........................                       [100%]

============= 419 passed, 5 skipped, 3 deselected in 14.80 seconds =============
/nix/store/cqhghj42751vsraps7nl5789fbvn8inz-python3.6-trio-0.4.0
```
