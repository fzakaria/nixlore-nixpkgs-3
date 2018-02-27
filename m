From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libofx: 0.9.10 -> 0.9.12
Date: Tue, 27 Feb 2018 05:55:55 +0000
Message-ID: <35793.c368756482@nixpkgs.nixlore.dev>
In-Reply-To: <35793@nixpkgs.nixlore.dev>
References: <35793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35793#issuecomment-368756482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35793&attempt_id=5ced5413-20eb-479d-b9c5-0518dcd523c2)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12
shrinking /nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12/bin/ofxdump
shrinking /nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12/bin/ofx2qif
shrinking /nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12/lib/libofx.so.7.0.1
gzipping man pages under /nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12/lib  /nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12/bin
patching script interpreter paths in /nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12
checking for references to /build in /nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12...
/nix/store/gzjp5ql1vhz2cicnrjv3h22lx0cdkikr-libofx-0.9.12
```
