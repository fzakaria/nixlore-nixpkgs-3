From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Mon, 26 Nov 2018 20:31:03 +0000
Message-ID: <51080.c441787099@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-441787099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=80e276c9-942d-4ec0-ab50-7ba2b05085c7)

Attempted: python3Packages.uarray

Partial log (click to expand)
```
uarray/optimize_test.py       8      4    50%
uarray/printing.py           40     17    58%
---------------------------------------------
TOTAL                       831    366    56%
Coverage XML written to file coverage.xml

!!!!!!!!!!!!!!!!!!! Interrupted: 1 errors during collection !!!!!!!!!!!!!!!!!!!!
=========================== 1 error in 1.67 seconds ============================
builder for '/nix/store/xgfwgngyc8bk2bbki63s35bw0m3grhkd-python3.7-uarray-0.4.drv' failed with exit code 2
error: build of '/nix/store/xgfwgngyc8bk2bbki63s35bw0m3grhkd-python3.7-uarray-0.4.drv' failed
```
