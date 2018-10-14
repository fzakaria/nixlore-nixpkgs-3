From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd_clientlib: 2.15 -> 2.16
Date: Sun, 14 Oct 2018 15:23:39 +0000
Message-ID: <48412.c429635284@nixpkgs.nixlore.dev>
In-Reply-To: <48412@nixpkgs.nixlore.dev>
References: <48412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48412#issuecomment-429635284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48412&attempt_id=d20c7df9-0a9b-464b-b631-e1878658f708)

Attempted: mpc_cli, mpd, mpdcron, ncmpc, ncmpcpp, ympd

The following builds were skipped because they don't evaluate on x86_64-darwin: ario, mpdscribble, vimpc

Partial log (click to expand)
```
gzipping man pages under /nix/store/n3f928s32mm4l4kdfjvnzamzwz87d7y3-ncmpcpp-0.8.2/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n3f928s32mm4l4kdfjvnzamzwz87d7y3-ncmpcpp-0.8.2/bin
patching script interpreter paths in /nix/store/n3f928s32mm4l4kdfjvnzamzwz87d7y3-ncmpcpp-0.8.2
/nix/store/c1jmkhcf3njv6i951k5g8066mmkn38nj-mpc-0.28
/nix/store/q2z1x0xj4gpw8ksafb444mrl1cgggqmh-mpd-0.20.21
/nix/store/2sw0psxhs4qy7b5fd0dvv5b5q79fgdlq-mpdcron-20130809
/nix/store/5qfrzjw1zsbibix0qr31gas4p8dpy9j1-ncmpc-0.31
/nix/store/n3f928s32mm4l4kdfjvnzamzwz87d7y3-ncmpcpp-0.8.2
/nix/store/hp6rvaqg67ll8dv6yrfg1rvxxd4c1spi-ympd-1.3.0
```
