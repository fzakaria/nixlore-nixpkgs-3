From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: 2.6.1 -> 2.6.3
Date: Sun, 22 Apr 2018 16:05:16 +0000
Message-ID: <36572.c383392166@nixpkgs.nixlore.dev>
In-Reply-To: <36572@nixpkgs.nixlore.dev>
References: <36572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36572#issuecomment-383392166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36572&attempt_id=11aeac60-5ecf-4911-8c1f-b900b331fb07)

Attempted: gperftools

Partial log (click to expand)
```
shrinking /nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3/lib/libtcmalloc_debug.so.4.5.1
shrinking /nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3/lib/libtcmalloc.so.4.5.1
shrinking /nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3/lib/libtcmalloc_minimal_debug.so.4.5.1
shrinking /nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3/lib/libtcmalloc_minimal.so.4.5.1
gzipping man pages under /nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3/lib  /nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3/bin
patching script interpreter paths in /nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3
checking for references to /build in /nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3...
/nix/store/4c3hc1fp8jibbpnmrv4j7vkbldl87i6w-gperftools-2.6.3
```
