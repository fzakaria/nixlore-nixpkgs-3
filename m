From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.distributed: 1.24.0 -> 1.24.1
Date: Sun, 18 Nov 2018 22:16:10 +0000
Message-ID: <50621.c439730839@nixpkgs.nixlore.dev>
In-Reply-To: <50621@nixpkgs.nixlore.dev>
References: <50621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50621#issuecomment-439730839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50621&attempt_id=215897cd-9556-40cc-b7c8-45f093ee828f)

Attempted: python36Packages.distributed

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1/lib  /nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1/bin
patching script interpreter paths in /nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1
checking for references to /build in /nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1...
wrapping `/nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1/bin/dask-worker'...
wrapping `/nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1/bin/dask-ssh'...
wrapping `/nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1/bin/dask-scheduler'...
wrapping `/nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1/bin/dask-remote'...
wrapping `/nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1/bin/dask-mpi'...
wrapping `/nix/store/48j1v895h27y9mkl1f54jb9cnjybfz87-python3.6-distributed-1.24.1/bin/dask-submit'...
```
