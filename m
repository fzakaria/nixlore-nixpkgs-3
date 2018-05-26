From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sat, 26 May 2018 22:07:46 +0000
Message-ID: <41118.c392291078@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392291078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=13483b65-a80f-45b8-be65-009edfc64ea6)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/rl6cf1647vc55rkmg4bw61x9ar6j6q82-libversion-2.6.0/bin/version_compare
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rl6cf1647vc55rkmg4bw61x9ar6j6q82-libversion-2.6.0
shrinking /nix/store/rl6cf1647vc55rkmg4bw61x9ar6j6q82-libversion-2.6.0/bin/version_compare
shrinking /nix/store/rl6cf1647vc55rkmg4bw61x9ar6j6q82-libversion-2.6.0/lib/libversion.so.0.0.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rl6cf1647vc55rkmg4bw61x9ar6j6q82-libversion-2.6.0/lib  /nix/store/rl6cf1647vc55rkmg4bw61x9ar6j6q82-libversion-2.6.0/bin
patching script interpreter paths in /nix/store/rl6cf1647vc55rkmg4bw61x9ar6j6q82-libversion-2.6.0
checking for references to /build in /nix/store/rl6cf1647vc55rkmg4bw61x9ar6j6q82-libversion-2.6.0...
/nix/store/rl6cf1647vc55rkmg4bw61x9ar6j6q82-libversion-2.6.0
```
