From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lynis: 2.6.9 -> 2.7.0
Date: Sat, 10 Nov 2018 13:35:36 +0000
Message-ID: <50045.c437584248@nixpkgs.nixlore.dev>
In-Reply-To: <50045@nixpkgs.nixlore.dev>
References: <50045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50045#issuecomment-437584248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50045&attempt_id=f52df44f-6a8a-4745-97ae-3f460bcf2c11)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rca93i66rc3pbp0h8kxyvfm1q4kj5ysl-lynis-2.7.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rca93i66rc3pbp0h8kxyvfm1q4kj5ysl-lynis-2.7.0/bin
patching script interpreter paths in /nix/store/rca93i66rc3pbp0h8kxyvfm1q4kj5ysl-lynis-2.7.0
/nix/store/rca93i66rc3pbp0h8kxyvfm1q4kj5ysl-lynis-2.7.0/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rca93i66rc3pbp0h8kxyvfm1q4kj5ysl-lynis-2.7.0...
/nix/store/rca93i66rc3pbp0h8kxyvfm1q4kj5ysl-lynis-2.7.0
```
