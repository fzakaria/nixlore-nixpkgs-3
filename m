From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sun, 02 Sep 2018 01:01:54 +0000
Message-ID: <45925.c417897618@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-417897618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=407f0d46-6434-4436-b6a4-316cebc1d827)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/sm0kzp4zmd2b0nsn9azq333rifc3nl5j-slurm-18.08.0-1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sm0kzp4zmd2b0nsn9azq333rifc3nl5j-slurm-18.08.0-1/lib  /nix/store/sm0kzp4zmd2b0nsn9azq333rifc3nl5j-slurm-18.08.0-1/bin  /nix/store/sm0kzp4zmd2b0nsn9azq333rifc3nl5j-slurm-18.08.0-1/sbin
patching script interpreter paths in /nix/store/sm0kzp4zmd2b0nsn9azq333rifc3nl5j-slurm-18.08.0-1
checking for references to /build in /nix/store/sm0kzp4zmd2b0nsn9azq333rifc3nl5j-slurm-18.08.0-1...
moving /nix/store/sm0kzp4zmd2b0nsn9azq333rifc3nl5j-slurm-18.08.0-1/sbin/* to /nix/store/sm0kzp4zmd2b0nsn9azq333rifc3nl5j-slurm-18.08.0-1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/5d49qj34yjrm8lfycig0swg3yvjja29m-slurm-18.08.0-1-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5d49qj34yjrm8lfycig0swg3yvjja29m-slurm-18.08.0-1-dev
checking for references to /build in /nix/store/5d49qj34yjrm8lfycig0swg3yvjja29m-slurm-18.08.0-1-dev...
```
