From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.08.27.00 -> 2018.10.29.00
Date: Sat, 03 Nov 2018 15:24:11 +0000
Message-ID: <49656.c435596054@nixpkgs.nixlore.dev>
In-Reply-To: <49656@nixpkgs.nixlore.dev>
References: <49656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49656#issuecomment-435596054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49656&attempt_id=b0e54fa3-86a8-43ee-b8d3-84b4e50d0c90)

Attempted: folly

Partial log (click to expand)
```
-- Installing: /nix/store/zvwrbs0vg2vd7p2zmgvlwcqv2j4qdpw8-folly-2018.10.29.00/lib/cmake/folly/folly-targets.cmake
-- Installing: /nix/store/zvwrbs0vg2vd7p2zmgvlwcqv2j4qdpw8-folly-2018.10.29.00/lib/cmake/folly/folly-targets-release.cmake
-- Installing: /nix/store/zvwrbs0vg2vd7p2zmgvlwcqv2j4qdpw8-folly-2018.10.29.00/lib/pkgconfig/libfolly.pc
-- Installing: /nix/store/zvwrbs0vg2vd7p2zmgvlwcqv2j4qdpw8-folly-2018.10.29.00/lib/libfollybenchmark.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zvwrbs0vg2vd7p2zmgvlwcqv2j4qdpw8-folly-2018.10.29.00
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zvwrbs0vg2vd7p2zmgvlwcqv2j4qdpw8-folly-2018.10.29.00/lib
patching script interpreter paths in /nix/store/zvwrbs0vg2vd7p2zmgvlwcqv2j4qdpw8-folly-2018.10.29.00
checking for references to /build in /nix/store/zvwrbs0vg2vd7p2zmgvlwcqv2j4qdpw8-folly-2018.10.29.00...
```
