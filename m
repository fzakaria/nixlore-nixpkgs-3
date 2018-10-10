From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwloc: 1.11.1 -> 2.0.2
Date: Wed, 10 Oct 2018 06:13:47 +0000
Message-ID: <48105.c428450472@nixpkgs.nixlore.dev>
In-Reply-To: <48105@nixpkgs.nixlore.dev>
References: <48105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48105#issuecomment-428450472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48105&attempt_id=5ed36573-5660-4364-bd17-89650362e31b)

Attempted: slurm

The following builds were skipped because they don't evaluate on aarch64-linux: hpx

Partial log (click to expand)
```
gzipping man pages under /nix/store/pb92x4zz9cjfym6i0lb8yrjai8p7dlf4-slurm-18.08.0-1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pb92x4zz9cjfym6i0lb8yrjai8p7dlf4-slurm-18.08.0-1/lib  /nix/store/pb92x4zz9cjfym6i0lb8yrjai8p7dlf4-slurm-18.08.0-1/bin  /nix/store/pb92x4zz9cjfym6i0lb8yrjai8p7dlf4-slurm-18.08.0-1/sbin
patching script interpreter paths in /nix/store/pb92x4zz9cjfym6i0lb8yrjai8p7dlf4-slurm-18.08.0-1
checking for references to /build in /nix/store/pb92x4zz9cjfym6i0lb8yrjai8p7dlf4-slurm-18.08.0-1...
moving /nix/store/pb92x4zz9cjfym6i0lb8yrjai8p7dlf4-slurm-18.08.0-1/sbin/* to /nix/store/pb92x4zz9cjfym6i0lb8yrjai8p7dlf4-slurm-18.08.0-1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/s8zhvvf9gfbvmw0z3rjjhin4xx1q70sn-slurm-18.08.0-1-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s8zhvvf9gfbvmw0z3rjjhin4xx1q70sn-slurm-18.08.0-1-dev
checking for references to /build in /nix/store/s8zhvvf9gfbvmw0z3rjjhin4xx1q70sn-slurm-18.08.0-1-dev...
```
