From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxel: 0.8.0 -> 0.8.1
Date: Sat, 13 Oct 2018 14:37:57 +0000
Message-ID: <47789.c429547241@nixpkgs.nixlore.dev>
In-Reply-To: <47789@nixpkgs.nixlore.dev>
References: <47789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47789#issuecomment-429547241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47789&attempt_id=48b64dd7-4812-47fd-a933-166f07ba45eb)

Attempted: goxel

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/7i0aajgnli2pw486vfzl0cs965sbnqx5-goxel-0.8.1/bin/goxel
shrinking RPATHs of ELF executables and libraries in /nix/store/7i0aajgnli2pw486vfzl0cs965sbnqx5-goxel-0.8.1
shrinking /nix/store/7i0aajgnli2pw486vfzl0cs965sbnqx5-goxel-0.8.1/bin/.goxel-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7i0aajgnli2pw486vfzl0cs965sbnqx5-goxel-0.8.1/bin
patching script interpreter paths in /nix/store/7i0aajgnli2pw486vfzl0cs965sbnqx5-goxel-0.8.1
checking for references to /build in /nix/store/7i0aajgnli2pw486vfzl0cs965sbnqx5-goxel-0.8.1...
/nix/store/7i0aajgnli2pw486vfzl0cs965sbnqx5-goxel-0.8.1
```
