From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.7.3 -> 1.7.9
Date: Thu, 06 Sep 2018 20:07:19 +0000
Message-ID: <46194.c419224226@nixpkgs.nixlore.dev>
In-Reply-To: <46194@nixpkgs.nixlore.dev>
References: <46194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46194#issuecomment-419224226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46194&attempt_id=95514d5a-0dbe-43d4-802c-5daac5020a83)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9/lib/rspamd/libTHNN.so
shrinking /nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9/bin/rspamc
shrinking /nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9/bin/rspamadm
shrinking /nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9/bin/rspamd
gzipping man pages under /nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9/lib  /nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9/bin
patching script interpreter paths in /nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9
/nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/kmkq9zpqcyn5ca2jdx739v8wqfsbbn7y-rspamd-1.7.9...
```
