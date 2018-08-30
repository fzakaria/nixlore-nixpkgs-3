From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: 3.6.1 -> 3.6.2
Date: Thu, 30 Aug 2018 23:02:16 +0000
Message-ID: <45826.c417494920@nixpkgs.nixlore.dev>
In-Reply-To: <45826@nixpkgs.nixlore.dev>
References: <45826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45826#issuecomment-417494920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45826&attempt_id=6e521101-bdd8-4e4b-b669-54374d210bb7)

Attempted: kid3

Partial log (click to expand)
```
shrinking /nix/store/hih6v7jqjl2s8hd2gkkqxmcv6wmj24bj-kid3-3.6.2/lib/kid3/libkid3-gui.so.3.6.2
shrinking /nix/store/hih6v7jqjl2s8hd2gkkqxmcv6wmj24bj-kid3-3.6.2/bin/kid3-cli
shrinking /nix/store/hih6v7jqjl2s8hd2gkkqxmcv6wmj24bj-kid3-3.6.2/bin/.kid3-qt-wrapped
gzipping man pages under /nix/store/hih6v7jqjl2s8hd2gkkqxmcv6wmj24bj-kid3-3.6.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hih6v7jqjl2s8hd2gkkqxmcv6wmj24bj-kid3-3.6.2/lib  /nix/store/hih6v7jqjl2s8hd2gkkqxmcv6wmj24bj-kid3-3.6.2/bin
patching script interpreter paths in /nix/store/hih6v7jqjl2s8hd2gkkqxmcv6wmj24bj-kid3-3.6.2
/nix/store/hih6v7jqjl2s8hd2gkkqxmcv6wmj24bj-kid3-3.6.2
checking for references to /build in /nix/store/hih6v7jqjl2s8hd2gkkqxmcv6wmj24bj-kid3-3.6.2...
postPatchMkspecs
```
