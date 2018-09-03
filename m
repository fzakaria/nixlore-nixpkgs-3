From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Various build fixes
Date: Mon, 03 Sep 2018 18:19:03 +0000
Message-ID: <45967.c418172698@nixpkgs.nixlore.dev>
In-Reply-To: <45967@nixpkgs.nixlore.dev>
References: <45967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45967#issuecomment-418172698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45967&attempt_id=c5a07edf-5546-480e-9fe9-5325936b590e)

Attempted: valadoc, SkypeExport, amule, imgcat, photoflow, sayonara, xfce4-13.xfce4-mixer

Partial log (click to expand)
```
shrinking /nix/store/mnizyfkrdavclikffc1ig58p4mq4gr0x-valadoc-0.36.1/lib/valadoc/doclets/gtkdoc/libdoclet.so
shrinking /nix/store/mnizyfkrdavclikffc1ig58p4mq4gr0x-valadoc-0.36.1/lib/valadoc/doclets/devhelp/libdoclet.so
shrinking /nix/store/mnizyfkrdavclikffc1ig58p4mq4gr0x-valadoc-0.36.1/lib/valadoc/doclets/html/libdoclet.so
shrinking /nix/store/mnizyfkrdavclikffc1ig58p4mq4gr0x-valadoc-0.36.1/lib/libvaladoc.so.0.0.0
gzipping man pages under /nix/store/mnizyfkrdavclikffc1ig58p4mq4gr0x-valadoc-0.36.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mnizyfkrdavclikffc1ig58p4mq4gr0x-valadoc-0.36.1/lib  /nix/store/mnizyfkrdavclikffc1ig58p4mq4gr0x-valadoc-0.36.1/bin
patching script interpreter paths in /nix/store/mnizyfkrdavclikffc1ig58p4mq4gr0x-valadoc-0.36.1
checking for references to /build in /nix/store/mnizyfkrdavclikffc1ig58p4mq4gr0x-valadoc-0.36.1...
error: build of '/nix/store/4qf6ri62djjnjfgdgs6qhs6xmdqq5ca6-photoflow-unstable-2018-08-28.drv' failed
```
