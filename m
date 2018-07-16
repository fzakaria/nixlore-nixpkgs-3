From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbcomp: 1.4.0 -> 1.4.2
Date: Mon, 16 Jul 2018 08:39:43 +0000
Message-ID: <43589.c405180957@nixpkgs.nixlore.dev>
In-Reply-To: <43589@nixpkgs.nixlore.dev>
References: <43589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43589#issuecomment-405180957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43589&attempt_id=25f2d364-7522-4dc5-bab8-5ff48086d331)

Attempted: xorg.xkbcomp

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3vfm5myibmlw7rjwwx6xmrm46agg55l3-xkbcomp-1.4.2
shrinking /nix/store/3vfm5myibmlw7rjwwx6xmrm46agg55l3-xkbcomp-1.4.2/bin/xkbcomp
gzipping man pages under /nix/store/3vfm5myibmlw7rjwwx6xmrm46agg55l3-xkbcomp-1.4.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3vfm5myibmlw7rjwwx6xmrm46agg55l3-xkbcomp-1.4.2/lib  /nix/store/3vfm5myibmlw7rjwwx6xmrm46agg55l3-xkbcomp-1.4.2/bin
patching script interpreter paths in /nix/store/3vfm5myibmlw7rjwwx6xmrm46agg55l3-xkbcomp-1.4.2
checking for references to /build in /nix/store/3vfm5myibmlw7rjwwx6xmrm46agg55l3-xkbcomp-1.4.2...
/nix/store/3vfm5myibmlw7rjwwx6xmrm46agg55l3-xkbcomp-1.4.2
```
