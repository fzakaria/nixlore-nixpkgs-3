From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.21 -> 4.22
Date: Tue, 10 Apr 2018 17:54:50 +0000
Message-ID: <38695.c380191120@nixpkgs.nixlore.dev>
In-Reply-To: <38695@nixpkgs.nixlore.dev>
References: <38695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38695#issuecomment-380191120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38695&attempt_id=6561dfc7-f198-4f85-93cc-ace25e1c861b)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x7d4g7rvf9z43xjz7mc8c4nzwphghjj7-strace-4.22
shrinking /nix/store/x7d4g7rvf9z43xjz7mc8c4nzwphghjj7-strace-4.22/bin/strace
gzipping man pages under /nix/store/x7d4g7rvf9z43xjz7mc8c4nzwphghjj7-strace-4.22/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x7d4g7rvf9z43xjz7mc8c4nzwphghjj7-strace-4.22/bin
patching script interpreter paths in /nix/store/x7d4g7rvf9z43xjz7mc8c4nzwphghjj7-strace-4.22
/nix/store/x7d4g7rvf9z43xjz7mc8c4nzwphghjj7-strace-4.22/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/x7d4g7rvf9z43xjz7mc8c4nzwphghjj7-strace-4.22/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/x7d4g7rvf9z43xjz7mc8c4nzwphghjj7-strace-4.22...
/nix/store/x7d4g7rvf9z43xjz7mc8c4nzwphghjj7-strace-4.22
```
