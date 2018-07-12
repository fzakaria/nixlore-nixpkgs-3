From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: enable optimizations
Date: Thu, 12 Jul 2018 23:38:40 +0000
Message-ID: <43442.c404682944@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442#issuecomment-404682944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43442&attempt_id=d22a0bbb-aef9-4ca6-97c6-79ac17aecdcd)

Attempted: python

Partial log (click to expand)
```
0:32:32 load avg: 81.04 [188/399] test_isinstance -- test_ioctl skipped
0:32:34 load avg: 82.56 [189/399] test_iter
0:32:38 load avg: 82.56 [190/399] test_iterlen
0:32:39 load avg: 89.08 [191/399] test_itertools
0:36:18 load avg: 95.85 [192/399] test_json -- test_itertools passed in 3 min 39 sec
0:37:50 load avg: 95.16 [193/399] test_kqueue -- test_json passed in 1 min 31 sec
0:37:51 load avg: 95.16 [194/399] test_largefile -- test_kqueue skipped
0:37:52 load avg: 95.16 [195/399] test_lib2to3
building of '/nix/store/sjyjccjvxcqr1kf6ij509j4jx9i28294-python-2.7.15.drv' timed out after 3600 seconds
error: build of '/nix/store/sjyjccjvxcqr1kf6ij509j4jx9i28294-python-2.7.15.drv' failed
```
