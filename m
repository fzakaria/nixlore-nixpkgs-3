From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 12:07:10 +0000
Message-ID: <45061.c413178323@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413178323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45061&attempt_id=271763ba-2ae7-4098-b469-b82b1d8edb9b)

Attempted: python3Packages.git-annex-adapter

The following builds were skipped because they don't evaluate on x86_64-darwin: python2Packages.git-annex-adapter

Partial log (click to expand)
```
  File "/nix/store/v02kjyb7x10f6afynvmzd5sa1rhfnp4f-python3-3.6.6/lib/python3.6/subprocess.py", line 1344, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'rev': 'rev'

----------------------------------------------------------------------
Ran 27 tests in 7.865s

FAILED (errors=1)
builder for '/nix/store/6shr4pgpgpa9x237s59mahmi5xxj348z-python3.6-git-annex-adapter-0.2.0.drv' failed with exit code 1
error: build of '/nix/store/6shr4pgpgpa9x237s59mahmi5xxj348z-python3.6-git-annex-adapter-0.2.0.drv' failed
```
