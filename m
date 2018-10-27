From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: 18.08.1.1 -> 18.08.3.1, pyslurm: 20180908 -> 18.08.3
Date: Sat, 27 Oct 2018 20:40:02 +0000
Message-ID: <49309.c433653526@nixpkgs.nixlore.dev>
In-Reply-To: <49309@nixpkgs.nixlore.dev>
References: <49309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49309#issuecomment-433653526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49309&attempt_id=9b211d41-79a7-4169-9ce2-e16da1974c22)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/w4r261rrgz7wn9b39ajzxww0rvvc4gzx-slurm-18.08.3.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4r261rrgz7wn9b39ajzxww0rvvc4gzx-slurm-18.08.3.1/lib  /nix/store/w4r261rrgz7wn9b39ajzxww0rvvc4gzx-slurm-18.08.3.1/bin  /nix/store/w4r261rrgz7wn9b39ajzxww0rvvc4gzx-slurm-18.08.3.1/sbin
patching script interpreter paths in /nix/store/w4r261rrgz7wn9b39ajzxww0rvvc4gzx-slurm-18.08.3.1
checking for references to /build in /nix/store/w4r261rrgz7wn9b39ajzxww0rvvc4gzx-slurm-18.08.3.1...
moving /nix/store/w4r261rrgz7wn9b39ajzxww0rvvc4gzx-slurm-18.08.3.1/sbin/* to /nix/store/w4r261rrgz7wn9b39ajzxww0rvvc4gzx-slurm-18.08.3.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/d3phdx60nw0xvmpkgmi7a7s2ah3zklpk-slurm-18.08.3.1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d3phdx60nw0xvmpkgmi7a7s2ah3zklpk-slurm-18.08.3.1-dev
checking for references to /build in /nix/store/d3phdx60nw0xvmpkgmi7a7s2ah3zklpk-slurm-18.08.3.1-dev...
```
