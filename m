From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 3.3.0 -> 3.4.0
Date: Fri, 06 Apr 2018 07:47:04 +0000
Message-ID: <38491.c379175630@nixpkgs.nixlore.dev>
In-Reply-To: <38491@nixpkgs.nixlore.dev>
References: <38491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38491#issuecomment-379175630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38491&attempt_id=ea8b7847-a3f6-40d3-8b4b-2f15492b81de)

Attempted: neofetch

Partial log (click to expand)
```
Installing ASCII files, man page and config file...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/039bbc120fmhx0hhlvdwdxknazrv1vjp-neofetch-3.4.0
gzipping man pages under /nix/store/039bbc120fmhx0hhlvdwdxknazrv1vjp-neofetch-3.4.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/039bbc120fmhx0hhlvdwdxknazrv1vjp-neofetch-3.4.0/bin
patching script interpreter paths in /nix/store/039bbc120fmhx0hhlvdwdxknazrv1vjp-neofetch-3.4.0
/nix/store/039bbc120fmhx0hhlvdwdxknazrv1vjp-neofetch-3.4.0/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/039bbc120fmhx0hhlvdwdxknazrv1vjp-neofetch-3.4.0...
/nix/store/039bbc120fmhx0hhlvdwdxknazrv1vjp-neofetch-3.4.0
```
