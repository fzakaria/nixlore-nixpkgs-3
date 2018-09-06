From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.7.3 -> 1.7.9
Date: Thu, 06 Sep 2018 20:03:25 +0000
Message-ID: <46194.c419223196@nixpkgs.nixlore.dev>
In-Reply-To: <46194@nixpkgs.nixlore.dev>
References: <46194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46194#issuecomment-419223196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46194&attempt_id=abf32f41-1c56-489d-a1eb-eabcee7b53c7)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9/lib/rspamd/librspamd-actrie.so
shrinking /nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9/bin/rspamadm
shrinking /nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9/bin/rspamc
shrinking /nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9/bin/rspamd
gzipping man pages under /nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9/lib  /nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9/bin
patching script interpreter paths in /nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9
/nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/ihq6mhdqcw16agalqkin48q8fy78rk5p-rspamd-1.7.9...
```
