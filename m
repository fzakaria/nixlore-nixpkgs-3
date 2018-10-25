From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.1.1 -> 18.08.3.1
Date: Thu, 25 Oct 2018 21:23:47 +0000
Message-ID: <49121.c433210847@nixpkgs.nixlore.dev>
In-Reply-To: <49121@nixpkgs.nixlore.dev>
References: <49121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49121#issuecomment-433210847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49121&attempt_id=0fd35432-7e05-48fe-882c-845e29682090)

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
