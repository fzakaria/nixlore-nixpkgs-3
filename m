From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.5 -> 17.11.6
Date: Thu, 17 May 2018 07:34:06 +0000
Message-ID: <40638.c389772993@nixpkgs.nixlore.dev>
In-Reply-To: <40638@nixpkgs.nixlore.dev>
References: <40638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40638#issuecomment-389772993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40638&attempt_id=7b1cf18a-badd-44ee-8cf5-88110fe4e209)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/gbpm6sx1rwp2lmnp7yrfjc3r2h23phfy-slurm-17.11.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbpm6sx1rwp2lmnp7yrfjc3r2h23phfy-slurm-17.11.6/lib  /nix/store/gbpm6sx1rwp2lmnp7yrfjc3r2h23phfy-slurm-17.11.6/bin  /nix/store/gbpm6sx1rwp2lmnp7yrfjc3r2h23phfy-slurm-17.11.6/sbin
patching script interpreter paths in /nix/store/gbpm6sx1rwp2lmnp7yrfjc3r2h23phfy-slurm-17.11.6
checking for references to /build in /nix/store/gbpm6sx1rwp2lmnp7yrfjc3r2h23phfy-slurm-17.11.6...
moving /nix/store/gbpm6sx1rwp2lmnp7yrfjc3r2h23phfy-slurm-17.11.6/sbin/* to /nix/store/gbpm6sx1rwp2lmnp7yrfjc3r2h23phfy-slurm-17.11.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/0zdhjnlf6xjjj96aw439mylqj4mkhpj5-slurm-17.11.6-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0zdhjnlf6xjjj96aw439mylqj4mkhpj5-slurm-17.11.6-dev
checking for references to /build in /nix/store/0zdhjnlf6xjjj96aw439mylqj4mkhpj5-slurm-17.11.6-dev...
```
