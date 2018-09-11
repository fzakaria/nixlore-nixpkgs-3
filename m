From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Tue, 11 Sep 2018 20:33:00 +0000
Message-ID: <44657.c420415508@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-420415508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44657&attempt_id=2df7148d-1c74-4042-8262-7f36ba6f100f)

Attempted: python2.pkgs.distributed, python3.pkgs.distributed, python2.pkgs.joblib, python3.pkgs.joblib

Partial log (click to expand)
```
distributed/tests/test_as_completed.py ..........                        [ 21%]
distributed/tests/test_asyncio.py ................s..                    [ 22%]
distributed/tests/test_asyncprocess.py ..........                        [ 23%]
distributed/tests/test_batched.py .......s.s..                           [ 24%]
distributed/tests/test_client.py .......................s.........ss.... [ 28%]
........................sss........X.ss....s.....s.......s.............. [ 34%]
................ssss.............................................s...... [ 40%]
............................/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux/setup: line 1290:  3123 Aborted                 py.test distributed -m "not avoid-travis" -r s --timeout-method=thread --timeout=0 --durations=20 --ignore="distributed/cli/tests"
builder for '/nix/store/h486hzbaqscqa8acbm0qaryjknlf073d-python3.6-distributed-1.22.1.drv' failed with exit code 134
error: build of '/nix/store/h486hzbaqscqa8acbm0qaryjknlf073d-python3.6-distributed-1.22.1.drv' failed
```
