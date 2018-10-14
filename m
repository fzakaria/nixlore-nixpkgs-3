From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.26.2 -> 3.27.1
Date: Sun, 14 Oct 2018 11:59:39 +0000
Message-ID: <48393.c429620533@nixpkgs.nixlore.dev>
In-Reply-To: <48393@nixpkgs.nixlore.dev>
References: <48393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48393#issuecomment-429620533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48393&attempt_id=914d26ad-f2d2-4e00-839b-6ff85fdae620)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.27.1
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z93sh5yf63hi20kk1aznc72ss62spjxj-Mopidy-Iris-3.27.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z93sh5yf63hi20kk1aznc72ss62spjxj-Mopidy-Iris-3.27.1/lib
patching script interpreter paths in /nix/store/z93sh5yf63hi20kk1aznc72ss62spjxj-Mopidy-Iris-3.27.1
/nix/store/z93sh5yf63hi20kk1aznc72ss62spjxj-Mopidy-Iris-3.27.1/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/z93sh5yf63hi20kk1aznc72ss62spjxj-Mopidy-Iris-3.27.1...
/nix/store/z93sh5yf63hi20kk1aznc72ss62spjxj-Mopidy-Iris-3.27.1
```
