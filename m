From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scikitlearn: apply `max_iter` patch from scikitlearn master
Date: Sat, 14 Jul 2018 11:24:16 +0000
Message-ID: <43483.c405016891@nixpkgs.nixlore.dev>
In-Reply-To: <43483@nixpkgs.nixlore.dev>
References: <43483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43483#issuecomment-405016891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43483&attempt_id=d58224c6-49bd-4d31-945e-5ecf7b6d9d4f)

Attempted: python2.pkgs.scikitlearn, python3.pkgs.scikitlearn

Partial log (click to expand)
```
                -5,          0,          0,          0,          0,...
>>  raise AssertionError('\nArrays are not almost equal to 15 decimals\n\n(mismatch 0.793650793651%)\n x: array([[         0,          0,          2,          0,          0,\n                 0,          0,          0,          0,          0,\n                -5,          0,          0,          0,          0,...\n y: array([[         0,          0,          2,          0,          0,\n                 0,          0,          0,          0,          0,\n                -5,          0,          0,          0,          0,...')


----------------------------------------------------------------------
Ran 8230 tests in 1472.104s

FAILED (SKIP=64, failures=1)
builder for '/nix/store/jqy4vvp2rg10rck1rbmnzm7wla7a89iw-python2.7-scikit-learn-0.19.1.drv' failed with exit code 1
error: build of '/nix/store/jqy4vvp2rg10rck1rbmnzm7wla7a89iw-python2.7-scikit-learn-0.19.1.drv', '/nix/store/xyhq27il2b8v2fqfjdkfly9knjnbw60w-python3.6-scikit-learn-0.19.1.drv' failed
```
