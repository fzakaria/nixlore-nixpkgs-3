From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: add lz4 dependency
Date: Sat, 06 Oct 2018 21:24:02 +0000
Message-ID: <47922.c427607347@nixpkgs.nixlore.dev>
In-Reply-To: <47922@nixpkgs.nixlore.dev>
References: <47922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47922#issuecomment-427607347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47922&attempt_id=36b6386e-da03-4e7c-a8b6-5287b6887bd2)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/669yw8krb2nhk0r7w5n33063plmnwiys-slurm-18.08.0-1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/669yw8krb2nhk0r7w5n33063plmnwiys-slurm-18.08.0-1/lib  /nix/store/669yw8krb2nhk0r7w5n33063plmnwiys-slurm-18.08.0-1/bin  /nix/store/669yw8krb2nhk0r7w5n33063plmnwiys-slurm-18.08.0-1/sbin
patching script interpreter paths in /nix/store/669yw8krb2nhk0r7w5n33063plmnwiys-slurm-18.08.0-1
checking for references to /build in /nix/store/669yw8krb2nhk0r7w5n33063plmnwiys-slurm-18.08.0-1...
moving /nix/store/669yw8krb2nhk0r7w5n33063plmnwiys-slurm-18.08.0-1/sbin/* to /nix/store/669yw8krb2nhk0r7w5n33063plmnwiys-slurm-18.08.0-1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/iyab16wbvhyydic6s2vr1mbp5radvmrv-slurm-18.08.0-1-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/iyab16wbvhyydic6s2vr1mbp5radvmrv-slurm-18.08.0-1-dev
checking for references to /build in /nix/store/iyab16wbvhyydic6s2vr1mbp5radvmrv-slurm-18.08.0-1-dev...
```
