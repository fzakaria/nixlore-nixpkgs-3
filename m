From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-18.03] slurm: Fix CVE-2018-7033
Date: Sun, 29 Apr 2018 05:45:04 +0000
Message-ID: <39668.c385227670@nixpkgs.nixlore.dev>
In-Reply-To: <39668@nixpkgs.nixlore.dev>
References: <39668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39668#issuecomment-385227670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39668&attempt_id=c8706ec5-c46f-4bd9-b722-ece7958d497b)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/3w0qx83265xm83hqf21ngzr4y7my749n-slurm-17.11.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3w0qx83265xm83hqf21ngzr4y7my749n-slurm-17.11.3/lib  /nix/store/3w0qx83265xm83hqf21ngzr4y7my749n-slurm-17.11.3/bin  /nix/store/3w0qx83265xm83hqf21ngzr4y7my749n-slurm-17.11.3/sbin
patching script interpreter paths in /nix/store/3w0qx83265xm83hqf21ngzr4y7my749n-slurm-17.11.3
checking for references to /build in /nix/store/3w0qx83265xm83hqf21ngzr4y7my749n-slurm-17.11.3...
moving /nix/store/3w0qx83265xm83hqf21ngzr4y7my749n-slurm-17.11.3/sbin/* to /nix/store/3w0qx83265xm83hqf21ngzr4y7my749n-slurm-17.11.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/gj0n8cmy21c40knb7aj8gm2bliw219qi-slurm-17.11.3-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/gj0n8cmy21c40knb7aj8gm2bliw219qi-slurm-17.11.3-dev
checking for references to /build in /nix/store/gj0n8cmy21c40knb7aj8gm2bliw219qi-slurm-17.11.3-dev...
```
