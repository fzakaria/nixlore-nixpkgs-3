From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Tue, 27 Feb 2018 15:30:43 +0000
Message-ID: <35162.c368917221@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-368917221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35162&attempt_id=e1c97674-5eb0-4622-930c-6bc5c742da5b)

Partial log (click to expand)
```
    stdout=subprocess.PIPE, close_fds=True)
  File "/nix/store/4llw0i5jbb7p5n0r58w9z0azqgx5wk09-python-2.7.14/lib/python2.7/subprocess.py", line 390, in __init__
    errread, errwrite)
  File "/nix/store/4llw0i5jbb7p5n0r58w9z0azqgx5wk09-python-2.7.14/lib/python2.7/subprocess.py", line 1025, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory
ERROR: could not load /private/tmp/nix-build-python2.7-cmd2-0.8.0.drv-0/source/tests/conftest.py

builder for '/nix/store/0ls5h4lzbv83543mjb91bs54xripip83-python2.7-cmd2-0.8.0.drv' failed with exit code 4
error: build of '/nix/store/0ls5h4lzbv83543mjb91bs54xripip83-python2.7-cmd2-0.8.0.drv', '/nix/store/pqrpqi18g2sk7ynilqxz5cf1f332bqn5-python3.6-cmd2-0.8.0.drv' failed
```
