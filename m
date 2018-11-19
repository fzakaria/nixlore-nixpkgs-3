From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: 2.2.1 -> 2.2.2
Date: Mon, 19 Nov 2018 18:18:37 +0000
Message-ID: <50761.c439991367@nixpkgs.nixlore.dev>
In-Reply-To: <50761@nixpkgs.nixlore.dev>
References: <50761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50761#issuecomment-439991367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50761&attempt_id=268a9bf2-59b2-4caf-b455-69065c763038)

Attempted: gflags

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z7y41mmwds49xmx7i4qx0sdnh9gn120p-google-gflags-2.2.2
shrinking /nix/store/z7y41mmwds49xmx7i4qx0sdnh9gn120p-google-gflags-2.2.2/lib/libgflags_nothreads.so.2.2.2
shrinking /nix/store/z7y41mmwds49xmx7i4qx0sdnh9gn120p-google-gflags-2.2.2/lib/libgflags.so.2.2.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7y41mmwds49xmx7i4qx0sdnh9gn120p-google-gflags-2.2.2/lib  /nix/store/z7y41mmwds49xmx7i4qx0sdnh9gn120p-google-gflags-2.2.2/bin
patching script interpreter paths in /nix/store/z7y41mmwds49xmx7i4qx0sdnh9gn120p-google-gflags-2.2.2
/nix/store/z7y41mmwds49xmx7i4qx0sdnh9gn120p-google-gflags-2.2.2/bin/gflags_completions.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/z7y41mmwds49xmx7i4qx0sdnh9gn120p-google-gflags-2.2.2...
/nix/store/z7y41mmwds49xmx7i4qx0sdnh9gn120p-google-gflags-2.2.2
```
