From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: 2.6.1 -> 2.6.3
Date: Thu, 08 Mar 2018 22:06:16 +0000
Message-ID: <36572.c371640815@nixpkgs.nixlore.dev>
In-Reply-To: <36572@nixpkgs.nixlore.dev>
References: <36572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36572#issuecomment-371640815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36572&attempt_id=b7893bb9-1ef6-4794-a7a8-c1f3bcb17577)

Partial log (click to expand)
```
shrinking /nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3/lib/libtcmalloc_debug.so.4.5.1
shrinking /nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3/lib/libtcmalloc.so.4.5.1
shrinking /nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3/lib/libtcmalloc_minimal_debug.so.4.5.1
shrinking /nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3/lib/libtcmalloc_minimal.so.4.5.1
gzipping man pages under /nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3/lib  /nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3/bin
patching script interpreter paths in /nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3
checking for references to /build in /nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3...
/nix/store/248flidzi1r44k6ql39cnw3sjnh5dffl-gperftools-2.6.3
```
