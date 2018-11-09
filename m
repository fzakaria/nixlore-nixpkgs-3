From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.distributed: 1.23.3 -> 1.24.0
Date: Fri, 09 Nov 2018 07:58:01 +0000
Message-ID: <49995.c437279676@nixpkgs.nixlore.dev>
In-Reply-To: <49995@nixpkgs.nixlore.dev>
References: <49995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49995#issuecomment-437279676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49995&attempt_id=21fb5d3e-5aab-4e01-935d-14c269862370)

Attempted: python36Packages.distributed

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/drc6f5q3fqash505a562aw8mg6pnw11q-python3.6-distributed-1.24.0/lib  /nix/store/drc6f5q3fqash505a562aw8mg6pnw11q-python3.6-distributed-1.24.0/bin
patching script interpreter paths in /nix/store/drc6f5q3fqash505a562aw8mg6pnw11q-python3.6-distributed-1.24.0
wrapping `/nix/store/drc6f5q3fqash505a562aw8mg6pnw11q-python3.6-distributed-1.24.0/bin/dask-mpi'...
wrapping `/nix/store/drc6f5q3fqash505a562aw8mg6pnw11q-python3.6-distributed-1.24.0/bin/dask-remote'...
wrapping `/nix/store/drc6f5q3fqash505a562aw8mg6pnw11q-python3.6-distributed-1.24.0/bin/dask-scheduler'...
wrapping `/nix/store/drc6f5q3fqash505a562aw8mg6pnw11q-python3.6-distributed-1.24.0/bin/dask-ssh'...
wrapping `/nix/store/drc6f5q3fqash505a562aw8mg6pnw11q-python3.6-distributed-1.24.0/bin/dask-submit'...
wrapping `/nix/store/drc6f5q3fqash505a562aw8mg6pnw11q-python3.6-distributed-1.24.0/bin/dask-worker'...
```
