From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trio: fix build
Date: Fri, 07 Sep 2018 23:01:00 +0000
Message-ID: <46342.c419588258@nixpkgs.nixlore.dev>
In-Reply-To: <46342@nixpkgs.nixlore.dev>
References: <46342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46342#issuecomment-419588258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46342&attempt_id=cd6b2b9b-dd5e-40c7-bab0-483a3c2cb76a)

Attempted: python36Packages.trio

Partial log (click to expand)
```
trio/tests/test_ssl.py ............................                      [ 74%]
trio/tests/test_sync.py .......................................          [ 82%]
trio/tests/test_testing.py ........................                      [ 87%]
trio/tests/test_threads.py .......................                       [ 92%]
trio/tests/test_timeouts.py ...                                          [ 93%]
trio/tests/test_util.py ..........................                       [ 99%]
trio/tests/test_wait_for_object.py ssss                                  [100%]

============= 457 passed, 9 skipped, 3 deselected in 47.70 seconds =============
/nix/store/snxqgqgbqbalbiq2pdn850gg5i9cnvqb-python3.6-trio-0.6.0
```
