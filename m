From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: 7.5p1 -> 7.6p1
Date: Fri, 06 Apr 2018 22:48:39 +0000
Message-ID: <38534.c379404402@nixpkgs.nixlore.dev>
In-Reply-To: <38534@nixpkgs.nixlore.dev>
References: <38534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38534#issuecomment-379404402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38534&attempt_id=107f616f-81f9-49f7-bf67-01a5a162433b)

Attempted: openssh_hpn

Partial log (click to expand)
```
shrinking /nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1/bin/ssh-add
shrinking /nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1/bin/scp
shrinking /nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1/bin/ssh
gzipping man pages under /nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1/libexec  /nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1/bin
patching script interpreter paths in /nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1
/nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1...
/nix/store/3xp9yrhn3sab3r9qc77mc890yc5k9v21-openssh-7.6p1
```
