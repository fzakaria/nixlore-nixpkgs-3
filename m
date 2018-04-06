From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Fri, 06 Apr 2018 11:30:21 +0000
Message-ID: <37762.c379226362@nixpkgs.nixlore.dev>
In-Reply-To: <37762@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#issuecomment-379226362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37762&attempt_id=84281f4f-198a-4cb5-a4dc-46ff6dcc6e28)

Attempted: python2.pkgs.hdbscan, python3.pkgs.hdbscan

Partial log (click to expand)
```
>>  raise AssertionError('\nArrays are not almost equal to 15 decimals\n\n(mismatch 0.793650793651%)\n x: array([[         0,          0,          2,          0,          0,\n                 0,          0,          0,          0,          0,\n                -5,          0,          0,          0,          0,...\n y: array([[         0,          0,          2,          0,          0,\n                 0,          0,          0,          0,          0,\n                -5,          0,          0,          0,          0,...')


----------------------------------------------------------------------
Ran 8229 tests in 1477.230s

FAILED (SKIP=64, failures=1)
builder for '/nix/store/19nzi7ikfhgz0csk3y8hbhj8wpxh55jy-python2.7-scikit-learn-0.19.1.drv' failed with exit code 1
cannot build derivation '/nix/store/ariqzmiq9i6icsmmyq64c54clny8cw78-python2.7-hdbscan-0.8.12.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ariqzmiq9i6icsmmyq64c54clny8cw78-python2.7-hdbscan-0.8.12.drv', '/nix/store/jj528nrarx23i5h5zvrpibklxpfzdxl3-python3.6-hdbscan-0.8.12.drv' failed
```
