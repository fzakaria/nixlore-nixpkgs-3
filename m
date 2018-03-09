From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse : init at unstable-2018-02-20
Date: Fri, 09 Mar 2018 21:29:26 +0000
Message-ID: <35042.c371950391@nixpkgs.nixlore.dev>
In-Reply-To: <35042@nixpkgs.nixlore.dev>
References: <35042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35042#issuecomment-371950391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35042&attempt_id=1cc21578-d12a-4479-9565-d7802c7ba54c)

Partial log (click to expand)
```
shrinking /nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20/bin/squashfuse_ll
shrinking /nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20/bin/squashfuse
shrinking /nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20/lib/libfuseprivate.so.0.0.0
shrinking /nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20/lib/libsquashfuse.so.0.0.0
gzipping man pages under /nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20/lib  /nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20/bin
patching script interpreter paths in /nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20
checking for references to /build in /nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20...
/nix/store/a648chriw1aqnr4djxqhh9ja4k027kk9-squashfuse-unstable-2018-02-20
```
