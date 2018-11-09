From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.distributed: 1.23.3 -> 1.24.0
Date: Fri, 09 Nov 2018 07:57:48 +0000
Message-ID: <49995.c437279640@nixpkgs.nixlore.dev>
In-Reply-To: <49995@nixpkgs.nixlore.dev>
References: <49995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49995#issuecomment-437279640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49995&attempt_id=d1e9e586-507a-4342-8630-329cd2f19a82)

Attempted: python36Packages.distributed

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0/lib  /nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0/bin
patching script interpreter paths in /nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0
checking for references to /build in /nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0...
wrapping `/nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0/bin/dask-worker'...
wrapping `/nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0/bin/dask-ssh'...
wrapping `/nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0/bin/dask-scheduler'...
wrapping `/nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0/bin/dask-remote'...
wrapping `/nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0/bin/dask-mpi'...
wrapping `/nix/store/1wkjqfnh3y43p8fkbl2scfdn8qwlr24a-python3.6-distributed-1.24.0/bin/dask-submit'...
```
