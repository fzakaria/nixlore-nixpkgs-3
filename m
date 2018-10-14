From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.7.9 -> 1.8.0
Date: Sun, 14 Oct 2018 02:22:04 +0000
Message-ID: <48363.c429590764@nixpkgs.nixlore.dev>
In-Reply-To: <48363@nixpkgs.nixlore.dev>
References: <48363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48363#issuecomment-429590764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48363&attempt_id=c5f8bef2-52b6-4795-b0cf-89488231d32a)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0/lib/rspamd/librspamd-actrie.so
shrinking /nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0/bin/rspamadm
shrinking /nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0/bin/rspamc
shrinking /nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0/bin/rspamd
gzipping man pages under /nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0/lib  /nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0/bin
patching script interpreter paths in /nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0
/nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/kh3qlqfcxnlq05h0haas2vqjz9sr9faz-rspamd-1.8.0...
```
