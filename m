From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.3.2 -> 2.3.3
Date: Thu, 20 Sep 2018 14:51:57 +0000
Message-ID: <46989.c423213164@nixpkgs.nixlore.dev>
In-Reply-To: <46989@nixpkgs.nixlore.dev>
References: <46989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46989#issuecomment-423213164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46989&attempt_id=715ad0cd-11a9-4570-b46b-7f0df7f07042)

Attempted: nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/g5qcyxc9nr82h0z3n4cfs87av4sqga2p-nfs-utils-2.3.3-lib/lib/libnfsidmap.so.1.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5qcyxc9nr82h0z3n4cfs87av4sqga2p-nfs-utils-2.3.3-lib/lib
patching script interpreter paths in /nix/store/g5qcyxc9nr82h0z3n4cfs87av4sqga2p-nfs-utils-2.3.3-lib
checking for references to /build in /nix/store/g5qcyxc9nr82h0z3n4cfs87av4sqga2p-nfs-utils-2.3.3-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/92iwvqn8in9ccxkaalfp30p1nk7ypmif-nfs-utils-2.3.3-man
gzipping man pages under /nix/store/92iwvqn8in9ccxkaalfp30p1nk7ypmif-nfs-utils-2.3.3-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/92iwvqn8in9ccxkaalfp30p1nk7ypmif-nfs-utils-2.3.3-man
checking for references to /build in /nix/store/92iwvqn8in9ccxkaalfp30p1nk7ypmif-nfs-utils-2.3.3-man...
```
