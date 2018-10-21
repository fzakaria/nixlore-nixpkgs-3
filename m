From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.7p1 -> 7.9p1
Date: Sun, 21 Oct 2018 16:01:54 +0000
Message-ID: <48784.c431680846@nixpkgs.nixlore.dev>
In-Reply-To: <48784@nixpkgs.nixlore.dev>
References: <48784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48784#issuecomment-431680846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48784&attempt_id=6e18979d-4840-49bf-9182-f7c42e3cad80)

Attempted: openssh

Partial log (click to expand)
```
shrinking /nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1/bin/ssh
shrinking /nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1/bin/sshd
shrinking /nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1/bin/scp
gzipping man pages under /nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1/libexec  /nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1/bin
patching script interpreter paths in /nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1
/nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1...
/nix/store/x6zhfr43k3mndmy66rm84lyfk8y934zz-openssh-7.9p1
```
