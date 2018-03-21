From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 21 Mar 2018 02:15:13 +0000
Message-ID: <37196.c374816584@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374816584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=da7d0980-623e-4162-a0c4-4d35d086dfdb)

Attempted: python2Packages.pyarrow

Partial log (click to expand)
```
.s.....................sssssssss.ss.....ss...........ssssss....s....sss. [ 60%]
s                                                                        [ 60%]
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/test_packers.py . [ 60%]
s......................................s.s.ss.s..........                [ 60%]
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/test_parquet.py . [ 60%]
ssssssssssssssssssssssssssssssssssssssss                                 [ 61%]
../../nix/store/x1ck7girhc5xwzd7wgr2kzj26gq5r9p2-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/test_pickle.py . [ 61%]
building of '/nix/store/rc8nf3sl2vr780kdalllkgfkcsgbn8a9-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/7ndpa30f7rdrc2157bfcj5hwxkbrdkba-python2.7-pyarrow-0.8.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7ndpa30f7rdrc2157bfcj5hwxkbrdkba-python2.7-pyarrow-0.8.0.drv' failed
```
