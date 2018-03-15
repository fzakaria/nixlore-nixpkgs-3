From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.6.6 -> 1.7.0
Date: Thu, 15 Mar 2018 12:37:13 +0000
Message-ID: <37097.c373361454@nixpkgs.nixlore.dev>
In-Reply-To: <37097@nixpkgs.nixlore.dev>
References: <37097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37097#issuecomment-373361454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37097&attempt_id=52a7bc6b-0da0-4687-9729-d1ab521228e5)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0/lib/rspamd/librspamd-actrie.so
shrinking /nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0/bin/rspamadm
shrinking /nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0/bin/rspamc
shrinking /nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0/bin/rspamd
gzipping man pages under /nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0/lib  /nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0/bin
patching script interpreter paths in /nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0
/nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/7bl9kqj0rcw76nbiv3dhdwrjp1ljr1zd-rspamd-1.7.0...
```
