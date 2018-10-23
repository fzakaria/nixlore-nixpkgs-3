From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.5.1 -> 0.5.2
Date: Tue, 23 Oct 2018 07:54:31 +0000
Message-ID: <48859.c432136499@nixpkgs.nixlore.dev>
In-Reply-To: <48859@nixpkgs.nixlore.dev>
References: <48859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48859#issuecomment-432136499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48859&attempt_id=817b7b6b-2759-489b-bed9-32681711c0e3)

Attempted: skim

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6y4q25anggw7kmqg8zivnmr9wbnqvsd-skim-0.5.2/bin
patching script interpreter paths in /nix/store/s6y4q25anggw7kmqg8zivnmr9wbnqvsd-skim-0.5.2
/nix/store/s6y4q25anggw7kmqg8zivnmr9wbnqvsd-skim-0.5.2/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/s6y4q25anggw7kmqg8zivnmr9wbnqvsd-skim-0.5.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/dxp3vf0vbp5v1vjbmv0cyv0vz1vg766n-skim-0.5.2-vim
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dxp3vf0vbp5v1vjbmv0cyv0vz1vg766n-skim-0.5.2-vim
checking for references to /build in /nix/store/dxp3vf0vbp5v1vjbmv0cyv0vz1vg766n-skim-0.5.2-vim...
/nix/store/s6y4q25anggw7kmqg8zivnmr9wbnqvsd-skim-0.5.2
```
