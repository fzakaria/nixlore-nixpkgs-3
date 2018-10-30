From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.0.1 -> 5.1.0
Date: Tue, 30 Oct 2018 21:51:39 +0000
Message-ID: <49374.c434483384@nixpkgs.nixlore.dev>
In-Reply-To: <49374@nixpkgs.nixlore.dev>
References: <49374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49374#issuecomment-434483384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49374&attempt_id=9955e346-e00f-4d43-aab1-adb15638e862)

Attempted: jemalloc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5jgf5gwrd9jhr5ni3dgxxni1bb1ndbrb-jemalloc-5.1.0
shrinking /nix/store/5jgf5gwrd9jhr5ni3dgxxni1bb1ndbrb-jemalloc-5.1.0/lib/libjemalloc.so.2
gzipping man pages under /nix/store/5jgf5gwrd9jhr5ni3dgxxni1bb1ndbrb-jemalloc-5.1.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5jgf5gwrd9jhr5ni3dgxxni1bb1ndbrb-jemalloc-5.1.0/lib  /nix/store/5jgf5gwrd9jhr5ni3dgxxni1bb1ndbrb-jemalloc-5.1.0/bin
patching script interpreter paths in /nix/store/5jgf5gwrd9jhr5ni3dgxxni1bb1ndbrb-jemalloc-5.1.0
/nix/store/5jgf5gwrd9jhr5ni3dgxxni1bb1ndbrb-jemalloc-5.1.0/bin/jemalloc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/5jgf5gwrd9jhr5ni3dgxxni1bb1ndbrb-jemalloc-5.1.0/bin/jemalloc-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5jgf5gwrd9jhr5ni3dgxxni1bb1ndbrb-jemalloc-5.1.0...
```
