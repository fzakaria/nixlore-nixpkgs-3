From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Wed, 23 May 2018 15:26:02 +0000
Message-ID: <40995.c391389469@nixpkgs.nixlore.dev>
In-Reply-To: <40995@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#issuecomment-391389469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40995&attempt_id=76353ff1-095b-4e20-85d7-d04bcb45f35e)

Attempted: python2Packages.fpylll, python3Packages.fpylll

Partial log (click to expand)
```
tests/test_precision.py .                                                [ 75%]
tests/test_pruner.py .                                                   [ 79%]
tests/test_random.py .                                                   [ 83%]
tests/test_simple_bkz.py ..                                              [ 91%]
tests/test_strategies.py .                                               [ 95%]
tests/test_util.py .                                                     [100%]

========================== 24 passed in 24.02 seconds ==========================
/nix/store/js2piqgvdna5jyn487l16vls55idny8l-python2.7-fpylll-0.4.0dev
/nix/store/dddj023c6mv44pafwfy10b8sxxcwzlfy-python3.6-fpylll-0.4.0dev
```
