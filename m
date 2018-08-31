From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: 1.0.3 -> 1.1.4
Date: Fri, 31 Aug 2018 18:38:14 +0000
Message-ID: <45815.c417754887@nixpkgs.nixlore.dev>
In-Reply-To: <45815@nixpkgs.nixlore.dev>
References: <45815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45815#issuecomment-417754887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45815&attempt_id=d71e91f4-4a9e-4cfc-b918-3c236c19ae77)

Attempted: rpcbind, nfs-utils, libnsl

Partial log (click to expand)
```
shrinking /nix/store/f2gqha2z59nfa8bdfx90figsim8m7d3k-nfs-utils-2.3.2-lib/lib/libnfsidmap.so.1.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f2gqha2z59nfa8bdfx90figsim8m7d3k-nfs-utils-2.3.2-lib/lib
patching script interpreter paths in /nix/store/f2gqha2z59nfa8bdfx90figsim8m7d3k-nfs-utils-2.3.2-lib
checking for references to /build in /nix/store/f2gqha2z59nfa8bdfx90figsim8m7d3k-nfs-utils-2.3.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/08y4n1czglabhfryaxaba3vfn18l5gpy-nfs-utils-2.3.2-man
gzipping man pages under /nix/store/08y4n1czglabhfryaxaba3vfn18l5gpy-nfs-utils-2.3.2-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/08y4n1czglabhfryaxaba3vfn18l5gpy-nfs-utils-2.3.2-man
checking for references to /build in /nix/store/08y4n1czglabhfryaxaba3vfn18l5gpy-nfs-utils-2.3.2-man...
```
