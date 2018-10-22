From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.7p1 -> 7.9p1
Date: Mon, 22 Oct 2018 09:55:38 +0000
Message-ID: <48784.c431790741@nixpkgs.nixlore.dev>
In-Reply-To: <48784@nixpkgs.nixlore.dev>
References: <48784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48784#issuecomment-431790741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48784&attempt_id=6c781644-77e5-4846-9ac3-7f592d36e66b)

Attempted: openssh_hpn, openssh_gssapi

Partial log (click to expand)
```
shrinking /nix/store/pmligmf1sj3gadagh7m2srj80irxhdac-openssh-7.9p1/bin/sftp
shrinking /nix/store/pmligmf1sj3gadagh7m2srj80irxhdac-openssh-7.9p1/bin/ssh-keygen
gzipping man pages under /nix/store/pmligmf1sj3gadagh7m2srj80irxhdac-openssh-7.9p1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pmligmf1sj3gadagh7m2srj80irxhdac-openssh-7.9p1/libexec  /nix/store/pmligmf1sj3gadagh7m2srj80irxhdac-openssh-7.9p1/bin
patching script interpreter paths in /nix/store/pmligmf1sj3gadagh7m2srj80irxhdac-openssh-7.9p1
/nix/store/pmligmf1sj3gadagh7m2srj80irxhdac-openssh-7.9p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pmligmf1sj3gadagh7m2srj80irxhdac-openssh-7.9p1...
/nix/store/0573949flahx2r2p60r8r58k721gdp01-openssh-7.8p1
/nix/store/pmligmf1sj3gadagh7m2srj80irxhdac-openssh-7.9p1
```
