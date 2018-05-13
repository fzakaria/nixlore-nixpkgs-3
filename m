From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rspamd: 1.6.6 -> 1.7.3
Date: Sun, 13 May 2018 01:41:33 +0000
Message-ID: <40414.c388594987@nixpkgs.nixlore.dev>
In-Reply-To: <40414@nixpkgs.nixlore.dev>
References: <40414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40414#issuecomment-388594987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40414&attempt_id=83939ec8-c741-4219-9095-93bb7fc6aab0)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3/lib/rspamd/libtorch.so
shrinking /nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3/lib/rspamd/libTH.so
shrinking /nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3/lib/rspamd/libTHNN.so
shrinking /nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3/lib/rspamd/libdecisiontree.so
gzipping man pages under /nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3/lib  /nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3/bin
patching script interpreter paths in /nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3
/nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/yhhmjaxnaqzmijqckyfghvrnyi9cvsns-rspamd-1.7.3...
```
