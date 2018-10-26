From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.8.0 -> 1.8.1
Date: Fri, 26 Oct 2018 09:46:48 +0000
Message-ID: <49144.c433352421@nixpkgs.nixlore.dev>
In-Reply-To: <49144@nixpkgs.nixlore.dev>
References: <49144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49144#issuecomment-433352421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49144&attempt_id=ef356ee0-7a17-4ea2-adf9-cf7a9263f6e1)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1/lib/rspamd/librspamd-actrie.so
shrinking /nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1/bin/rspamadm
shrinking /nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1/bin/rspamc
shrinking /nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1/bin/rspamd
gzipping man pages under /nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1/lib  /nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1/bin
patching script interpreter paths in /nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1
/nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/dxnq92dgiaqdqpil1dplrw71zpi1m24s-rspamd-1.8.1...
```
