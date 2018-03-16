From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: use go 1.9 instead of 1.10
Date: Fri, 16 Mar 2018 11:12:02 +0000
Message-ID: <37164.c373682446@nixpkgs.nixlore.dev>
In-Reply-To: <37164@nixpkgs.nixlore.dev>
References: <37164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37164#issuecomment-373682446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37164&attempt_id=581964e4-f30e-4d2e-8fd1-f2d6c8d040a6)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6v01zz2sdh3j8yqilbs4nglg4xqaz5zd-kubernetes-1.9.1-man
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/6v01zz2sdh3j8yqilbs4nglg4xqaz5zd-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/923n8mx8dcz8zp0p1jfk35cx94716fsx-kubernetes-1.9.1-pause
shrinking /nix/store/923n8mx8dcz8zp0p1jfk35cx94716fsx-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/923n8mx8dcz8zp0p1jfk35cx94716fsx-kubernetes-1.9.1-pause/bin 
patching script interpreter paths in /nix/store/923n8mx8dcz8zp0p1jfk35cx94716fsx-kubernetes-1.9.1-pause
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/923n8mx8dcz8zp0p1jfk35cx94716fsx-kubernetes-1.9.1-pause...
/nix/store/npv5a4ja62pbphwgza4hbsb2zj51sq8r-kubernetes-1.9.1
```
