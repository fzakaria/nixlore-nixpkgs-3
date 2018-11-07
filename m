From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaccounts-glib: 1.23 -> 1.24
Date: Wed, 07 Nov 2018 22:09:46 +0000
Message-ID: <49887.c436796122@nixpkgs.nixlore.dev>
In-Reply-To: <49887@nixpkgs.nixlore.dev>
References: <49887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49887#issuecomment-436796122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49887&attempt_id=51730b23-2db3-4ef1-b31f-2ecd15810214)

Attempted: gnome3.evolution-data-server

Partial log (click to expand)
```
shrinking /nix/store/n9s64wc007n4bcraffy9vpf9ganlb3yn-evolution-data-server-3.28.5/lib/libedata-cal-1.2.so.28.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9s64wc007n4bcraffy9vpf9ganlb3yn-evolution-data-server-3.28.5/lib  /nix/store/n9s64wc007n4bcraffy9vpf9ganlb3yn-evolution-data-server-3.28.5/libexec
patching script interpreter paths in /nix/store/n9s64wc007n4bcraffy9vpf9ganlb3yn-evolution-data-server-3.28.5
checking for references to /build in /nix/store/n9s64wc007n4bcraffy9vpf9ganlb3yn-evolution-data-server-3.28.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/9dgwzmsy33s9g4v0hs531a8yk6k13dn8-evolution-data-server-3.28.5-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9dgwzmsy33s9g4v0hs531a8yk6k13dn8-evolution-data-server-3.28.5-dev/lib
patching script interpreter paths in /nix/store/9dgwzmsy33s9g4v0hs531a8yk6k13dn8-evolution-data-server-3.28.5-dev
checking for references to /build in /nix/store/9dgwzmsy33s9g4v0hs531a8yk6k13dn8-evolution-data-server-3.28.5-dev...
```
