From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 3.3.0 -> 3.4.0
Date: Fri, 06 Apr 2018 07:47:21 +0000
Message-ID: <38491.c379175706@nixpkgs.nixlore.dev>
In-Reply-To: <38491@nixpkgs.nixlore.dev>
References: <38491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38491#issuecomment-379175706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38491&attempt_id=2088a482-e265-4d6c-9a64-9c4f27c1b5fb)

Attempted: neofetch

Partial log (click to expand)
```
Installing ASCII files, man page and config file...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c85asrbg6059v0glqdj7ja9zd0hjnkym-neofetch-3.4.0
gzipping man pages under /nix/store/c85asrbg6059v0glqdj7ja9zd0hjnkym-neofetch-3.4.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c85asrbg6059v0glqdj7ja9zd0hjnkym-neofetch-3.4.0/bin
patching script interpreter paths in /nix/store/c85asrbg6059v0glqdj7ja9zd0hjnkym-neofetch-3.4.0
/nix/store/c85asrbg6059v0glqdj7ja9zd0hjnkym-neofetch-3.4.0/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/c85asrbg6059v0glqdj7ja9zd0hjnkym-neofetch-3.4.0...
/nix/store/c85asrbg6059v0glqdj7ja9zd0hjnkym-neofetch-3.4.0
```
