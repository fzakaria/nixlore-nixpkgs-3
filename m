From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.22 -> 4.23
Date: Sun, 17 Jun 2018 01:24:42 +0000
Message-ID: <42119.c397848305@nixpkgs.nixlore.dev>
In-Reply-To: <42119@nixpkgs.nixlore.dev>
References: <42119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42119#issuecomment-397848305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42119&attempt_id=cd16f68b-c836-426b-affa-93aa2b3c5280)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/14ssx1nrlc4cshvhf6hgzgmmmm7dzq59-strace-4.23
shrinking /nix/store/14ssx1nrlc4cshvhf6hgzgmmmm7dzq59-strace-4.23/bin/strace
gzipping man pages under /nix/store/14ssx1nrlc4cshvhf6hgzgmmmm7dzq59-strace-4.23/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14ssx1nrlc4cshvhf6hgzgmmmm7dzq59-strace-4.23/bin
patching script interpreter paths in /nix/store/14ssx1nrlc4cshvhf6hgzgmmmm7dzq59-strace-4.23
/nix/store/14ssx1nrlc4cshvhf6hgzgmmmm7dzq59-strace-4.23/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/14ssx1nrlc4cshvhf6hgzgmmmm7dzq59-strace-4.23/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ffzbcnc5yc57sqzkznfb5f9dixqvkxkv-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/14ssx1nrlc4cshvhf6hgzgmmmm7dzq59-strace-4.23...
/nix/store/14ssx1nrlc4cshvhf6hgzgmmmm7dzq59-strace-4.23
```
