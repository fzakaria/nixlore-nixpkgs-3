From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgtpuzzles: 20171029.69773d8 -> 20180409.d95f476
Date: Fri, 13 Apr 2018 19:19:23 +0000
Message-ID: <38914.c381236641@nixpkgs.nixlore.dev>
In-Reply-To: <38914@nixpkgs.nixlore.dev>
References: <38914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38914#issuecomment-381236641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38914&attempt_id=ab8ca5cc-b25a-4bd7-bc16-b38cd5210adf)

Attempted: sgtpuzzles

Partial log (click to expand)
```
/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install: error writing '/nix/store/bh5fzicrqrcm82fazzycvmm228r555vv-sgt-puzzles-r20180409.d95f476/bin/undead': No space left on device
/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install: error writing '/nix/store/bh5fzicrqrcm82fazzycvmm228r555vv-sgt-puzzles-r20180409.d95f476/bin/unequal': No space left on device
/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install: error writing '/nix/store/bh5fzicrqrcm82fazzycvmm228r555vv-sgt-puzzles-r20180409.d95f476/bin/unruly': No space left on device
/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install: error writing '/nix/store/bh5fzicrqrcm82fazzycvmm228r555vv-sgt-puzzles-r20180409.d95f476/bin/untangle': No space left on device
make[1]: *** [Makefile:1397: install-binPROGRAMS] Error 1
make[1]: Leaving directory '/build/puzzles-20180409.d95f476'
make: *** [Makefile:2727: install-am] Error 2
builder for '/nix/store/4r2dl51119kyc363ap0l8vjvfgp2h422-sgt-puzzles-r20180409.d95f476.drv' failed with exit code 2
note: build failure may have been caused by lack of free disk space
error: build of '/nix/store/4r2dl51119kyc363ap0l8vjvfgp2h422-sgt-puzzles-r20180409.d95f476.drv' failed
```
