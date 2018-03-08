From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: 2.6.1 -> 2.6.3
Date: Thu, 08 Mar 2018 22:10:58 +0000
Message-ID: <36572.c371642026@nixpkgs.nixlore.dev>
In-Reply-To: <36572@nixpkgs.nixlore.dev>
References: <36572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36572#issuecomment-371642026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36572&attempt_id=2ac409a7-9dad-432a-90fd-bc6e9074dcad)

Partial log (click to expand)
```
shrinking /nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3/lib/libtcmalloc_minimal.so.4.5.1
shrinking /nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3/lib/libtcmalloc_debug.so.4.5.1
shrinking /nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3/lib/libtcmalloc.so.4.5.1
shrinking /nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3/lib/libtcmalloc_and_profiler.so.4.5.1
gzipping man pages under /nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3/lib  /nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3/bin 
patching script interpreter paths in /nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3
checking for references to /tmp/nix-build-gperftools-2.6.3.drv-0 in /nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3...
/nix/store/ba54ymdab4y2jcxwbmn71sm698cy1wik-gperftools-2.6.3
```
