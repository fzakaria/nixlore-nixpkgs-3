From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trio: fix build
Date: Fri, 07 Sep 2018 23:00:39 +0000
Message-ID: <46342.c419588202@nixpkgs.nixlore.dev>
In-Reply-To: <46342@nixpkgs.nixlore.dev>
References: <46342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46342#issuecomment-419588202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46342&attempt_id=42549f3e-d820-4c3f-925a-e74deb895a62)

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

============ 456 passed, 10 skipped, 3 deselected in 16.14 seconds =============
/nix/store/ldbbfs2wrf3bphsnapzb376mjnw5azk7-python3.6-trio-0.6.0
```
