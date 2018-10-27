From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: 18.08.1.1 -> 18.08.3.1, pyslurm: 20180908 -> 18.08.3
Date: Sat, 27 Oct 2018 20:41:35 +0000
Message-ID: <49309.c433653620@nixpkgs.nixlore.dev>
In-Reply-To: <49309@nixpkgs.nixlore.dev>
References: <49309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49309#issuecomment-433653620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49309&attempt_id=68e7c274-bc85-4cfe-8c95-187a36cd3c42)

Attempted: python36Packages.pyslurm

Partial log (click to expand)
```
Successfully installed pyslurm-18.8.3.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bpysl05rzg2mz55swngcrd7s9b9vcwzi-python3.6-pyslurm-18-08-3
shrinking /nix/store/bpysl05rzg2mz55swngcrd7s9b9vcwzi-python3.6-pyslurm-18-08-3/lib/python3.6/site-packages/pyslurm/pyslurm.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bpysl05rzg2mz55swngcrd7s9b9vcwzi-python3.6-pyslurm-18-08-3/lib
patching script interpreter paths in /nix/store/bpysl05rzg2mz55swngcrd7s9b9vcwzi-python3.6-pyslurm-18-08-3
checking for references to /build in /nix/store/bpysl05rzg2mz55swngcrd7s9b9vcwzi-python3.6-pyslurm-18-08-3...
/nix/store/bpysl05rzg2mz55swngcrd7s9b9vcwzi-python3.6-pyslurm-18-08-3
```
