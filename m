From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.24 -> 4.25
Date: Wed, 31 Oct 2018 13:14:28 +0000
Message-ID: <49518.c434681728@nixpkgs.nixlore.dev>
In-Reply-To: <49518@nixpkgs.nixlore.dev>
References: <49518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49518#issuecomment-434681728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49518&attempt_id=55886b77-bc4d-4b94-b498-2c884c462fef)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xs2rs652qmnd0h55jx96wg2hl49mznra-strace-4.25
shrinking /nix/store/xs2rs652qmnd0h55jx96wg2hl49mznra-strace-4.25/bin/strace
gzipping man pages under /nix/store/xs2rs652qmnd0h55jx96wg2hl49mznra-strace-4.25/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xs2rs652qmnd0h55jx96wg2hl49mznra-strace-4.25/bin
patching script interpreter paths in /nix/store/xs2rs652qmnd0h55jx96wg2hl49mznra-strace-4.25
/nix/store/xs2rs652qmnd0h55jx96wg2hl49mznra-strace-4.25/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/xs2rs652qmnd0h55jx96wg2hl49mznra-strace-4.25/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xs2rs652qmnd0h55jx96wg2hl49mznra-strace-4.25...
/nix/store/xs2rs652qmnd0h55jx96wg2hl49mznra-strace-4.25
```
