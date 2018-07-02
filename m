From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rspamd: 1.6.6 -> 1.7.4
Date: Mon, 02 Jul 2018 17:19:30 +0000
Message-ID: <42858.c401874521@nixpkgs.nixlore.dev>
In-Reply-To: <42858@nixpkgs.nixlore.dev>
References: <42858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42858#issuecomment-401874521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42858&attempt_id=c4617bed-00d6-41f6-a10b-40bb1909db60)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3/lib/rspamd/librspamd-actrie.so
shrinking /nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3/bin/rspamadm
shrinking /nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3/bin/rspamc
shrinking /nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3/bin/rspamd
gzipping man pages under /nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3/lib  /nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3/bin
patching script interpreter paths in /nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3
/nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/9msmjqnhfn8hb6888p5xw97ns73k9jw1-rspamd-1.7.3...
```
