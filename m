From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: fix source tarball
Date: Mon, 26 Feb 2018 23:20:22 +0000
Message-ID: <35686.c368686859@nixpkgs.nixlore.dev>
In-Reply-To: <35686@nixpkgs.nixlore.dev>
References: <35686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35686#issuecomment-368686859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35686&attempt_id=ba495019-b6d1-47b5-9418-6e69225f7fc0)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dp68xhpqzkrk1r8lnl148q969la9dzvc-strace-4.21
shrinking /nix/store/dp68xhpqzkrk1r8lnl148q969la9dzvc-strace-4.21/bin/strace
gzipping man pages under /nix/store/dp68xhpqzkrk1r8lnl148q969la9dzvc-strace-4.21/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dp68xhpqzkrk1r8lnl148q969la9dzvc-strace-4.21/bin
patching script interpreter paths in /nix/store/dp68xhpqzkrk1r8lnl148q969la9dzvc-strace-4.21
/nix/store/dp68xhpqzkrk1r8lnl148q969la9dzvc-strace-4.21/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/dp68xhpqzkrk1r8lnl148q969la9dzvc-strace-4.21/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/dp68xhpqzkrk1r8lnl148q969la9dzvc-strace-4.21...
/nix/store/dp68xhpqzkrk1r8lnl148q969la9dzvc-strace-4.21
```
