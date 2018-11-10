From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocr: 0.51 -> 0.52
Date: Sat, 10 Nov 2018 00:51:49 +0000
Message-ID: <50095.c437540808@nixpkgs.nixlore.dev>
In-Reply-To: <50095@nixpkgs.nixlore.dev>
References: <50095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50095#issuecomment-437540808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50095&attempt_id=0fd9e4a6-0019-4820-9fe3-a9a4ea4f87a0)

Attempted: gocr

Partial log (click to expand)
```
shrinking /nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52/lib/libPgm2asc.so
shrinking /nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52/lib/libPgm2asc.0.52.so
shrinking /nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52/bin/gocr
gzipping man pages under /nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52/lib  /nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52/bin
patching script interpreter paths in /nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52
/nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52/bin/gocr.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52...
/nix/store/rwll4599mrqnd0xihp6d8zmmvb224564-gocr-0.52
```
