From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwloc: 1.11.1 -> 2.0.2
Date: Tue, 09 Oct 2018 22:04:29 +0000
Message-ID: <48105.c428369022@nixpkgs.nixlore.dev>
In-Reply-To: <48105@nixpkgs.nixlore.dev>
References: <48105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48105#issuecomment-428369022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48105&attempt_id=30aafdfd-550e-4d9d-90f2-2807306d287a)

Attempted: slurm

The following builds were skipped because they don't evaluate on aarch64-linux: hpx

Partial log (click to expand)
```
gzipping man pages under /nix/store/6hwif52vsxngjfsl56lqfhlr91f9v7vf-slurm-18.08.0-1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6hwif52vsxngjfsl56lqfhlr91f9v7vf-slurm-18.08.0-1/lib  /nix/store/6hwif52vsxngjfsl56lqfhlr91f9v7vf-slurm-18.08.0-1/bin  /nix/store/6hwif52vsxngjfsl56lqfhlr91f9v7vf-slurm-18.08.0-1/sbin
patching script interpreter paths in /nix/store/6hwif52vsxngjfsl56lqfhlr91f9v7vf-slurm-18.08.0-1
checking for references to /build in /nix/store/6hwif52vsxngjfsl56lqfhlr91f9v7vf-slurm-18.08.0-1...
moving /nix/store/6hwif52vsxngjfsl56lqfhlr91f9v7vf-slurm-18.08.0-1/sbin/* to /nix/store/6hwif52vsxngjfsl56lqfhlr91f9v7vf-slurm-18.08.0-1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/qw3ljln3kg3mw8qawhfpqaw0p6549c9w-slurm-18.08.0-1-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qw3ljln3kg3mw8qawhfpqaw0p6549c9w-slurm-18.08.0-1-dev
checking for references to /build in /nix/store/qw3ljln3kg3mw8qawhfpqaw0p6549c9w-slurm-18.08.0-1-dev...
```
