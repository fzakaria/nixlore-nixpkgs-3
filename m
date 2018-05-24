From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Thu, 24 May 2018 13:23:55 +0000
Message-ID: <40995.c391713063@nixpkgs.nixlore.dev>
In-Reply-To: <40995@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#issuecomment-391713063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40995&attempt_id=7eb3435e-27c1-44af-9dbd-1fb09bc36141)

Attempted: python2Packages.fpylll, python3Packages.fpylll

Partial log (click to expand)
```
tests/test_pruner.py::test_pruner PASSED                                 [ 79%]
tests/test_random.py::test_randomize PASSED                              [ 83%]
tests/test_simple_bkz.py::test_simple_bkz_init PASSED                    [ 87%]
tests/test_simple_bkz.py::test_simple_bkz_reduction PASSED               [ 91%]
tests/test_strategies.py::test_linear_pruning PASSED                     [ 95%]
tests/test_util.py::test_gh PASSED                                       [100%]

========================== 24 passed in 27.27 seconds ==========================
/nix/store/qgi5lb3f2j150fmkfv9qvxq2gwwfm92x-python2.7-fpylll-0.4.1dev
/nix/store/v4zjl5nszflfm05nd3ng4d4j54z0cprv-python3.6-fpylll-0.4.1dev
```
