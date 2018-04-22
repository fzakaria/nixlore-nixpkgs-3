From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: 2.6.1 -> 2.6.3
Date: Sun, 22 Apr 2018 16:04:28 +0000
Message-ID: <36572.c383392114@nixpkgs.nixlore.dev>
In-Reply-To: <36572@nixpkgs.nixlore.dev>
References: <36572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36572#issuecomment-383392114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36572&attempt_id=27c3f8e7-ca0a-4f44-bd5b-cb8604243187)

Attempted: gperftools

Partial log (click to expand)
```
shrinking /nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3/lib/libtcmalloc.so.4.5.1
shrinking /nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3/lib/libtcmalloc_debug.so.4.5.1
shrinking /nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3/lib/libprofiler.so.0.4.16
shrinking /nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3/lib/libtcmalloc_and_profiler.so.4.5.1
gzipping man pages under /nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3/lib  /nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3/bin
patching script interpreter paths in /nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3
checking for references to /build in /nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3...
/nix/store/kqlavdmnqhnd9pnviwhji8762gfkhf1d-gperftools-2.6.3
```
