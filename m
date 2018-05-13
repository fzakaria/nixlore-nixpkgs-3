From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rspamd: 1.6.6 -> 1.7.3
Date: Sun, 13 May 2018 01:48:38 +0000
Message-ID: <40414.c388595222@nixpkgs.nixlore.dev>
In-Reply-To: <40414@nixpkgs.nixlore.dev>
References: <40414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40414#issuecomment-388595222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40414&attempt_id=a47b44f8-c372-4afa-8ce5-97e7a2020a7e)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3/lib/rspamd/librspamd-actrie.so
shrinking /nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3/bin/rspamadm
shrinking /nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3/bin/rspamc
shrinking /nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3/bin/rspamd
gzipping man pages under /nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3/lib  /nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3/bin
patching script interpreter paths in /nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3
/nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/riyxm8n6n2j5y63gr3b6zx1v268sqrgy-rspamd-1.7.3...
```
