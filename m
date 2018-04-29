From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-17.09] slurm: Fix CVE-2018-7033
Date: Sun, 29 Apr 2018 06:52:40 +0000
Message-ID: <39667.c385230206@nixpkgs.nixlore.dev>
In-Reply-To: <39667@nixpkgs.nixlore.dev>
References: <39667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39667#issuecomment-385230206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39667&attempt_id=c2090a53-9d78-480c-9348-66c1991e41de)

Attempted: slurm

Partial log (click to expand)
```
shrinking /nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9/lib/libslurm.so.31.0.0
gzipping man pages under /nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9/share/man/
stripping (with flags -S) in /nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9/lib  /nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9/bin  /nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9/sbin
patching script interpreter paths in /nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9
checking for references to /build in /nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9...
moving /nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9/sbin/* to /nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/62mrdlwbgw8a40yn6i97ifc4wh1qj569-slurm-17.02.9-dev
patching script interpreter paths in /nix/store/62mrdlwbgw8a40yn6i97ifc4wh1qj569-slurm-17.02.9-dev
checking for references to /build in /nix/store/62mrdlwbgw8a40yn6i97ifc4wh1qj569-slurm-17.02.9-dev...
/nix/store/bniaw44xcfgsk3n18gjj74zf1d6d4rp4-slurm-17.02.9
```
