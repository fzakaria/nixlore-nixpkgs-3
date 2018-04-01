From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imbalanced-learn: 0.3.2 -> 0.3.3, fix build
Date: Sun, 01 Apr 2018 01:08:59 +0000
Message-ID: <38245.c377734984@nixpkgs.nixlore.dev>
In-Reply-To: <38245@nixpkgs.nixlore.dev>
References: <38245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38245#issuecomment-377734984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38245&attempt_id=a7204326-b56e-4ed9-9887-2c88e6ae0e88)

Attempted: python27Packages.imbalanced-learn, python36Packages.imbalanced-learn

Partial log (click to expand)
```
../../nix/store/ysa7ndiz6mhzh2cpa8dj65myjp7332br-python3.6-pandas-0.22.0/lib/python3.6/site-packages/pandas/tests/io/test_stata.py . [ 65%]
........................................................................ [ 65%]
........................................................................ [ 66%]
........................................................................ [ 66%]
........................................................................ [ 66%]
building of '/nix/store/qaan05bxk57cz3gcqn1ykld9v4884p22-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/sfjf2mv5chrnwkq55xlw3znqsggn1zr4-python2.7-imbalanced-learn-0.3.3.drv': 2 dependencies couldn't be built
building of '/nix/store/qs99hvyac7xkv7fzazgqwlhxkvkc0rc1-python3.6-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/a5f4imgvxh4z7vqklyihqvs4ymix4n34-python3.6-imbalanced-learn-0.3.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/a5f4imgvxh4z7vqklyihqvs4ymix4n34-python3.6-imbalanced-learn-0.3.3.drv', '/nix/store/sfjf2mv5chrnwkq55xlw3znqsggn1zr4-python2.7-imbalanced-learn-0.3.3.drv' failed
```
