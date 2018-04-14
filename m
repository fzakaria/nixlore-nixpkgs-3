From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fpylll: init at 0.3.0dev
Date: Sat, 14 Apr 2018 07:35:50 +0000
Message-ID: <38790.c381310651@nixpkgs.nixlore.dev>
In-Reply-To: <38790@nixpkgs.nixlore.dev>
References: <38790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38790#issuecomment-381310651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38790&attempt_id=53e1a5fc-be9e-4b77-9dcd-5e12774fc47b)

Attempted: python3.pkgs.fpylll

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.fpyll

Partial log (click to expand)
```
tests/test_numpy.py ..                                                   [ 70%]
tests/test_precision.py .                                                [ 75%]
tests/test_pruner.py .                                                   [ 79%]
tests/test_random.py .                                                   [ 83%]
tests/test_simple_bkz.py ..                                              [ 91%]
tests/test_strategies.py .                                               [ 95%]
tests/test_util.py .                                                     [100%]

========================== 24 passed in 21.62 seconds ==========================
/nix/store/zmkqa0y4dqba09z2wppw5dssnm4qpgc6-python3.6-fpylll-0.3.0dev
```
