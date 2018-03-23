From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepathy-gabble: fix source URL
Date: Fri, 23 Mar 2018 15:46:42 +0000
Message-ID: <37702.c375709494@nixpkgs.nixlore.dev>
In-Reply-To: <37702@nixpkgs.nixlore.dev>
References: <37702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37702#issuecomment-375709494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37702&attempt_id=04b71490-53ec-4466-a986-b7562c899758)

Attempted: telepathy-gabble

Partial log (click to expand)
```
shrinking /nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3/lib/telepathy/gabble-0/plugins/libconsole.so
shrinking /nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3/lib/telepathy/gabble-0/lib/libgabble-plugins-0.18.3.so
shrinking /nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3/lib/telepathy/gabble-0/lib/libwocky-telepathy-gabble-0.18.3.so
gzipping man pages under /nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3/lib  /nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3/libexec  /nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3/bin
patching script interpreter paths in /nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3
/nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3/bin/telepathy-gabble-xmpp-console: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
checking for references to /build in /nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3...
/nix/store/fm7nlvvnz4f8kxknkmi8wn137pxvi8kn-telepathy-gabble-0.18.3
```
