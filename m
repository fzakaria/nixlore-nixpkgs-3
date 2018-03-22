From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-open: 1.3.1 -> 2.0.0
Date: Thu, 22 Mar 2018 16:22:51 +0000
Message-ID: <37632.c375367866@nixpkgs.nixlore.dev>
In-Reply-To: <37632@nixpkgs.nixlore.dev>
References: <37632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37632#issuecomment-375367866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37632&attempt_id=f4e49c0f-f528-460b-86e7-7291cbfa7f95)

Attempted: gitAndTools.git-open

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v7bs034px4fn7rc080vz28kcps2sy2jd-git-open-2.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7bs034px4fn7rc080vz28kcps2sy2jd-git-open-2.0.0/bin
patching script interpreter paths in /nix/store/v7bs034px4fn7rc080vz28kcps2sy2jd-git-open-2.0.0
/nix/store/v7bs034px4fn7rc080vz28kcps2sy2jd-git-open-2.0.0/bin/.git-open-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/v7bs034px4fn7rc080vz28kcps2sy2jd-git-open-2.0.0...
/nix/store/v7bs034px4fn7rc080vz28kcps2sy2jd-git-open-2.0.0
```
