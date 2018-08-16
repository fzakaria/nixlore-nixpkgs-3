From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.23 -> 4.24
Date: Thu, 16 Aug 2018 13:18:14 +0000
Message-ID: <45115.c413542313@nixpkgs.nixlore.dev>
In-Reply-To: <45115@nixpkgs.nixlore.dev>
References: <45115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45115#issuecomment-413542313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45115&attempt_id=2bd8596d-6965-4bd8-b6a4-72795f763658)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k5lp7l5w547lc1d3c1713mlj9516drq3-strace-4.24
shrinking /nix/store/k5lp7l5w547lc1d3c1713mlj9516drq3-strace-4.24/bin/strace
gzipping man pages under /nix/store/k5lp7l5w547lc1d3c1713mlj9516drq3-strace-4.24/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5lp7l5w547lc1d3c1713mlj9516drq3-strace-4.24/bin
patching script interpreter paths in /nix/store/k5lp7l5w547lc1d3c1713mlj9516drq3-strace-4.24
/nix/store/k5lp7l5w547lc1d3c1713mlj9516drq3-strace-4.24/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl"
/nix/store/k5lp7l5w547lc1d3c1713mlj9516drq3-strace-4.24/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/k5lp7l5w547lc1d3c1713mlj9516drq3-strace-4.24...
/nix/store/k5lp7l5w547lc1d3c1713mlj9516drq3-strace-4.24
```
