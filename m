From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Assorted darwin/macOS fixes
Date: Fri, 17 Aug 2018 06:16:34 +0000
Message-ID: <45183.c413768677@nixpkgs.nixlore.dev>
In-Reply-To: <45183@nixpkgs.nixlore.dev>
References: <45183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45183#issuecomment-413768677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45183&attempt_id=44ea5e22-5af7-4203-82c3-a2c0add9d9da)

Attempted: chuck, doomseeker, libglvnd, nodejs, v8, wireshark

Partial log (click to expand)
```
shrinking /nix/store/b8c9z6758zvnd6hhh3y6yv5nb5wwrhsm-wireshark-qt-2.6.2/lib/wireshark/plugins/2.6/epan/stats_tree.so
shrinking /nix/store/b8c9z6758zvnd6hhh3y6yv5nb5wwrhsm-wireshark-qt-2.6.2/lib/wireshark/plugins/2.6/epan/wimaxasncp.so
shrinking /nix/store/b8c9z6758zvnd6hhh3y6yv5nb5wwrhsm-wireshark-qt-2.6.2/lib/libwireshark.so.11.1.2
shrinking /nix/store/b8c9z6758zvnd6hhh3y6yv5nb5wwrhsm-wireshark-qt-2.6.2/lib/libwscodecs.so.2.0.0
gzipping man pages under /nix/store/b8c9z6758zvnd6hhh3y6yv5nb5wwrhsm-wireshark-qt-2.6.2/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8c9z6758zvnd6hhh3y6yv5nb5wwrhsm-wireshark-qt-2.6.2/lib  /nix/store/b8c9z6758zvnd6hhh3y6yv5nb5wwrhsm-wireshark-qt-2.6.2/bin
patching script interpreter paths in /nix/store/b8c9z6758zvnd6hhh3y6yv5nb5wwrhsm-wireshark-qt-2.6.2
checking for references to /build in /nix/store/b8c9z6758zvnd6hhh3y6yv5nb5wwrhsm-wireshark-qt-2.6.2...
postPatchMkspecs
```
