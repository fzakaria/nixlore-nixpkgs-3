From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgit2: bump for bug fixes as well as security fixes
Date: Tue, 30 Oct 2018 23:00:05 +0000
Message-ID: <49494.c434500882@nixpkgs.nixlore.dev>
In-Reply-To: <49494@nixpkgs.nixlore.dev>
References: <49494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49494#issuecomment-434500882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49494&attempt_id=472d8602-0f02-4c68-8d8e-945ae1e2d7af)

Attempted: libgit2

Partial log (click to expand)
```
-- Installing: /nix/store/3mwxdbrvarn4qmk0cjqs0akffy9vylmx-libgit2-0.26.8/include/git2/refdb.h
-- Installing: /nix/store/3mwxdbrvarn4qmk0cjqs0akffy9vylmx-libgit2-0.26.8/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3mwxdbrvarn4qmk0cjqs0akffy9vylmx-libgit2-0.26.8
shrinking /nix/store/3mwxdbrvarn4qmk0cjqs0akffy9vylmx-libgit2-0.26.8/lib/libgit2.so.0.26.8
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3mwxdbrvarn4qmk0cjqs0akffy9vylmx-libgit2-0.26.8/lib
patching script interpreter paths in /nix/store/3mwxdbrvarn4qmk0cjqs0akffy9vylmx-libgit2-0.26.8
checking for references to /build in /nix/store/3mwxdbrvarn4qmk0cjqs0akffy9vylmx-libgit2-0.26.8...
/nix/store/3mwxdbrvarn4qmk0cjqs0akffy9vylmx-libgit2-0.26.8
```
