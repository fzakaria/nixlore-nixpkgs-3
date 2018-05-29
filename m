From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] remove some format hardenings
Date: Tue, 29 May 2018 03:56:44 +0000
Message-ID: <41192.c392645926@nixpkgs.nixlore.dev>
In-Reply-To: <41192@nixpkgs.nixlore.dev>
References: <41192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41192#issuecomment-392645926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41192&attempt_id=6f110d37-ad61-4f78-8768-04e85480dc5e)

Attempted: linuxPackages.perf

The following builds were skipped because they don't evaluate on x86_64-linux: haskellPackages.ghc802

Partial log (click to expand)
```
/nix/store/xmissrgpzr4nmypcmphgf2mn5ni0xpzx-perf-linux-4.14.44/libexec/perf-core/scripts/perl/bin/rw-by-file-report: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/xmissrgpzr4nmypcmphgf2mn5ni0xpzx-perf-linux-4.14.44/libexec/perf-core/scripts/perl/rwtop.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/kag4rrbjj5hih61dlagry62v82l0gscw-perl-5.24.3/bin/perl -w"
/nix/store/xmissrgpzr4nmypcmphgf2mn5ni0xpzx-perf-linux-4.14.44/libexec/perf-core/scripts/perl/wakeup-latency.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/kag4rrbjj5hih61dlagry62v82l0gscw-perl-5.24.3/bin/perl -w"
/nix/store/xmissrgpzr4nmypcmphgf2mn5ni0xpzx-perf-linux-4.14.44/libexec/perf-core/perf-with-kcore: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/xmissrgpzr4nmypcmphgf2mn5ni0xpzx-perf-linux-4.14.44...
moving /nix/store/xmissrgpzr4nmypcmphgf2mn5ni0xpzx-perf-linux-4.14.44/lib64/* to /nix/store/xmissrgpzr4nmypcmphgf2mn5ni0xpzx-perf-linux-4.14.44/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/929f5q1zbf6gwa4l4bq4kra9w0rg3jx5-perf-linux-4.14.44-debug
patching script interpreter paths in /nix/store/929f5q1zbf6gwa4l4bq4kra9w0rg3jx5-perf-linux-4.14.44-debug
checking for references to /build in /nix/store/929f5q1zbf6gwa4l4bq4kra9w0rg3jx5-perf-linux-4.14.44-debug...
/nix/store/xmissrgpzr4nmypcmphgf2mn5ni0xpzx-perf-linux-4.14.44
```
