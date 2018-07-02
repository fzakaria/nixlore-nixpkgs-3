From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: export QT_PLUGIN_PATH in shellHook
Date: Mon, 02 Jul 2018 10:34:53 +0000
Message-ID: <42864.c401758074@nixpkgs.nixlore.dev>
In-Reply-To: <42864@nixpkgs.nixlore.dev>
References: <42864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42864#issuecomment-401758074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42864&attempt_id=13752c10-357b-4254-9b09-703cbcf9a3ce)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/b5yycqxv897bdhvzpycp2rchvzybc666-wireshark-qt-2.6.1/bin/sharkd
shrinking /nix/store/b5yycqxv897bdhvzpycp2rchvzybc666-wireshark-qt-2.6.1/bin/rawshark
shrinking /nix/store/b5yycqxv897bdhvzpycp2rchvzybc666-wireshark-qt-2.6.1/bin/tshark
gzipping man pages under /nix/store/b5yycqxv897bdhvzpycp2rchvzybc666-wireshark-qt-2.6.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5yycqxv897bdhvzpycp2rchvzybc666-wireshark-qt-2.6.1/lib  /nix/store/b5yycqxv897bdhvzpycp2rchvzybc666-wireshark-qt-2.6.1/bin
patching script interpreter paths in /nix/store/b5yycqxv897bdhvzpycp2rchvzybc666-wireshark-qt-2.6.1
checking for references to /build in /nix/store/b5yycqxv897bdhvzpycp2rchvzybc666-wireshark-qt-2.6.1...
postPatchMkspecs
/nix/store/b5yycqxv897bdhvzpycp2rchvzybc666-wireshark-qt-2.6.1
```
