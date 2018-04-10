From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.21 -> 4.22
Date: Tue, 10 Apr 2018 17:57:20 +0000
Message-ID: <38695.c380191967@nixpkgs.nixlore.dev>
In-Reply-To: <38695@nixpkgs.nixlore.dev>
References: <38695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38695#issuecomment-380191967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38695&attempt_id=1caa0bed-4fed-48e8-aa53-7a30f980fa7f)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ql2c0pq19xagam9szfg7f8p6f8vg82ph-strace-4.22
shrinking /nix/store/ql2c0pq19xagam9szfg7f8p6f8vg82ph-strace-4.22/bin/strace
gzipping man pages under /nix/store/ql2c0pq19xagam9szfg7f8p6f8vg82ph-strace-4.22/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ql2c0pq19xagam9szfg7f8p6f8vg82ph-strace-4.22/bin
patching script interpreter paths in /nix/store/ql2c0pq19xagam9szfg7f8p6f8vg82ph-strace-4.22
/nix/store/ql2c0pq19xagam9szfg7f8p6f8vg82ph-strace-4.22/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ql2c0pq19xagam9szfg7f8p6f8vg82ph-strace-4.22/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/ql2c0pq19xagam9szfg7f8p6f8vg82ph-strace-4.22...
/nix/store/ql2c0pq19xagam9szfg7f8p6f8vg82ph-strace-4.22
```
