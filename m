From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.8.0 -> 1.8.1
Date: Fri, 26 Oct 2018 09:54:13 +0000
Message-ID: <49144.c433354625@nixpkgs.nixlore.dev>
In-Reply-To: <49144@nixpkgs.nixlore.dev>
References: <49144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49144#issuecomment-433354625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49144&attempt_id=7a6c9ba6-4981-42e4-80ad-6bfe44316884)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1/lib/rspamd/librspamd-actrie.so
shrinking /nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1/bin/rspamd
shrinking /nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1/bin/rspamadm
shrinking /nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1/bin/rspamc
gzipping man pages under /nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1/lib  /nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1/bin
patching script interpreter paths in /nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1
/nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/25i8x2msnqv3h7sz69jrx07j0f5kwmrq-rspamd-1.8.1...
```
