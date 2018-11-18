From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.distributed: 1.24.0 -> 1.24.1
Date: Sun, 18 Nov 2018 20:00:23 +0000
Message-ID: <50621.c439721056@nixpkgs.nixlore.dev>
In-Reply-To: <50621@nixpkgs.nixlore.dev>
References: <50621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50621#issuecomment-439721056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50621&attempt_id=fd074a04-507b-4fd7-b0c9-a0bd2a326e9a)

Attempted: python36Packages.distributed

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1/lib  /nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1/bin
patching script interpreter paths in /nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1
wrapping `/nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1/bin/dask-mpi'...
wrapping `/nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1/bin/dask-remote'...
wrapping `/nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1/bin/dask-scheduler'...
wrapping `/nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1/bin/dask-ssh'...
wrapping `/nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1/bin/dask-submit'...
wrapping `/nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1/bin/dask-worker'...
/nix/store/f118gl3lvmlrzw6qvv493vh8j4yhvl2i-python3.6-distributed-1.24.1
```
