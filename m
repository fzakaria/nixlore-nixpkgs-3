From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb: use jemalloc 4.5.0
Date: Mon, 16 Apr 2018 14:26:07 +0000
Message-ID: <38995.c381617835@nixpkgs.nixlore.dev>
In-Reply-To: <38995@nixpkgs.nixlore.dev>
References: <38995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38995#issuecomment-381617835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38995&attempt_id=6ae9229c-aadc-4434-bbd9-e27812de66c4)

Attempted: jemalloc450, jemalloc

Partial log (click to expand)
```
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 doc/jemalloc.html /nix/store/lgc5kk6257vp2plrl04vf5d5gz6wqwpl-jemalloc-4.5.0/share/doc/jemalloc
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -d /nix/store/lgc5kk6257vp2plrl04vf5d5gz6wqwpl-jemalloc-4.5.0/share/man/man3
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 doc/jemalloc.3 /nix/store/lgc5kk6257vp2plrl04vf5d5gz6wqwpl-jemalloc-4.5.0/share/man/man3
post-installation fixup
gzipping man pages under /nix/store/lgc5kk6257vp2plrl04vf5d5gz6wqwpl-jemalloc-4.5.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lgc5kk6257vp2plrl04vf5d5gz6wqwpl-jemalloc-4.5.0/lib  /nix/store/lgc5kk6257vp2plrl04vf5d5gz6wqwpl-jemalloc-4.5.0/bin
patching script interpreter paths in /nix/store/lgc5kk6257vp2plrl04vf5d5gz6wqwpl-jemalloc-4.5.0
/nix/store/lgc5kk6257vp2plrl04vf5d5gz6wqwpl-jemalloc-4.5.0/bin/jemalloc-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/lgc5kk6257vp2plrl04vf5d5gz6wqwpl-jemalloc-4.5.0/bin/jemalloc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
```
