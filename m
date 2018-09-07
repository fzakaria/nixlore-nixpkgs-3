From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trio: fix build
Date: Fri, 07 Sep 2018 23:00:44 +0000
Message-ID: <46342.c419588221@nixpkgs.nixlore.dev>
In-Reply-To: <46342@nixpkgs.nixlore.dev>
References: <46342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46342#issuecomment-419588221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46342&attempt_id=a515b613-96c1-45e1-8d6b-231cbf06340d)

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

============= 457 passed, 9 skipped, 3 deselected in 14.46 seconds =============
/nix/store/m62w0f01b8cm099qbb5lx9dxly4qkb0b-python3.6-trio-0.6.0
```
