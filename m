From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.2 -> 2.9.4
Date: Fri, 07 Sep 2018 01:24:17 +0000
Message-ID: <46254.c419291006@nixpkgs.nixlore.dev>
In-Reply-To: <46254@nixpkgs.nixlore.dev>
References: <46254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46254#issuecomment-419291006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46254&attempt_id=6067fa36-8d7f-4247-b204-c4fbf953f14d)

Attempted: libcouchbase

Partial log (click to expand)
```
-- Installing: /nix/store/6zv9pnhl510blhmfrlpg9rmk2cw84919-libcouchbase-2.9.4/include/libcouchbase/libevent_io_opts.h
-- Installing: /nix/store/6zv9pnhl510blhmfrlpg9rmk2cw84919-libcouchbase-2.9.4/lib/libcouchbase_libevent.dylib
-- Installing: /nix/store/6zv9pnhl510blhmfrlpg9rmk2cw84919-libcouchbase-2.9.4/include/libcouchbase/libev_io_opts.h
-- Installing: /nix/store/6zv9pnhl510blhmfrlpg9rmk2cw84919-libcouchbase-2.9.4/include/libcouchbase/select_io_opts.h
post-installation fixup
gzipping man pages under /nix/store/6zv9pnhl510blhmfrlpg9rmk2cw84919-libcouchbase-2.9.4/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6zv9pnhl510blhmfrlpg9rmk2cw84919-libcouchbase-2.9.4/lib  /nix/store/6zv9pnhl510blhmfrlpg9rmk2cw84919-libcouchbase-2.9.4/bin
patching script interpreter paths in /nix/store/6zv9pnhl510blhmfrlpg9rmk2cw84919-libcouchbase-2.9.4
/nix/store/6zv9pnhl510blhmfrlpg9rmk2cw84919-libcouchbase-2.9.4
```
