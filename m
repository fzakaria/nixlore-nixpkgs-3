From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: fix build on case-insensitive filesystems
Date: Sat, 31 Mar 2018 09:49:14 +0000
Message-ID: <38157.c377680990@nixpkgs.nixlore.dev>
In-Reply-To: <38157@nixpkgs.nixlore.dev>
References: <38157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38157#issuecomment-377680990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38157&attempt_id=ee00e6eb-d2f6-46e6-a284-0918082200e6)

Attempted: gflags

Partial log (click to expand)
```
-- Installing: /nix/store/rkxs7y2qs4nb7bk277whsg5zg345mnlc-gflags-2.2.1/bin/gflags_completions.sh
-- Installing: /nix/store/rkxs7y2qs4nb7bk277whsg5zg345mnlc-gflags-2.2.1/lib/pkgconfig/gflags.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rkxs7y2qs4nb7bk277whsg5zg345mnlc-gflags-2.2.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rkxs7y2qs4nb7bk277whsg5zg345mnlc-gflags-2.2.1/lib  /nix/store/rkxs7y2qs4nb7bk277whsg5zg345mnlc-gflags-2.2.1/bin
patching script interpreter paths in /nix/store/rkxs7y2qs4nb7bk277whsg5zg345mnlc-gflags-2.2.1
/nix/store/rkxs7y2qs4nb7bk277whsg5zg345mnlc-gflags-2.2.1/bin/gflags_completions.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/rkxs7y2qs4nb7bk277whsg5zg345mnlc-gflags-2.2.1...
/nix/store/rkxs7y2qs4nb7bk277whsg5zg345mnlc-gflags-2.2.1
```
