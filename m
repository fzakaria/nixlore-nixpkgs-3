From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.02.9 -> 17.11.3
Date: Wed, 28 Feb 2018 04:14:07 +0000
Message-ID: <36023.c369116046@nixpkgs.nixlore.dev>
In-Reply-To: <36023@nixpkgs.nixlore.dev>
References: <36023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36023#issuecomment-369116046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36023&attempt_id=c7ee7801-0623-49cb-9e5e-bd1f7694b7e2)

Partial log (click to expand)
```
gzipping man pages under /nix/store/lp32291f98zl5fzhbzvd4icjl2s6mdad-slurm-17.11.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lp32291f98zl5fzhbzvd4icjl2s6mdad-slurm-17.11.3/lib  /nix/store/lp32291f98zl5fzhbzvd4icjl2s6mdad-slurm-17.11.3/bin  /nix/store/lp32291f98zl5fzhbzvd4icjl2s6mdad-slurm-17.11.3/sbin 
patching script interpreter paths in /nix/store/lp32291f98zl5fzhbzvd4icjl2s6mdad-slurm-17.11.3
checking for references to /tmp/nix-build-slurm-17.11.3.drv-0 in /nix/store/lp32291f98zl5fzhbzvd4icjl2s6mdad-slurm-17.11.3...
moving /nix/store/lp32291f98zl5fzhbzvd4icjl2s6mdad-slurm-17.11.3/sbin/* to /nix/store/lp32291f98zl5fzhbzvd4icjl2s6mdad-slurm-17.11.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/w1zfyq1lsz5m01p7wvr6p3i750cijvpr-slurm-17.11.3-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/w1zfyq1lsz5m01p7wvr6p3i750cijvpr-slurm-17.11.3-dev
checking for references to /tmp/nix-build-slurm-17.11.3.drv-0 in /nix/store/w1zfyq1lsz5m01p7wvr6p3i750cijvpr-slurm-17.11.3-dev...
```
