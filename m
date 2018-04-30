From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: 2.6.1 -> 2.6.3
Date: Mon, 30 Apr 2018 06:57:34 +0000
Message-ID: <36572.c385324458@nixpkgs.nixlore.dev>
In-Reply-To: <36572@nixpkgs.nixlore.dev>
References: <36572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36572#issuecomment-385324458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36572&attempt_id=bfee90e7-dd71-4733-bdb0-6735d02d0c16)

Attempted: gperftools

Partial log (click to expand)
```
shrinking /nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3/lib/libtcmalloc_debug.so.4.5.1
shrinking /nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3/lib/libtcmalloc.so.4.5.1
shrinking /nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3/lib/libtcmalloc_minimal_debug.so.4.5.1
shrinking /nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3/lib/libtcmalloc_minimal.so.4.5.1
gzipping man pages under /nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3/lib  /nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3/bin
patching script interpreter paths in /nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3
checking for references to /build in /nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3...
/nix/store/nw4msqc7z0z1qwb3vy0mi0jpv79vxzyh-gperftools-2.6.3
```
