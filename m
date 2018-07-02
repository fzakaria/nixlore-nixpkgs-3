From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rspamd: 1.6.6 -> 1.7.4
Date: Mon, 02 Jul 2018 03:10:03 +0000
Message-ID: <42858.c401659551@nixpkgs.nixlore.dev>
In-Reply-To: <42858@nixpkgs.nixlore.dev>
References: <42858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42858#issuecomment-401659551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42858&attempt_id=9285b1d9-b96b-49c3-ad05-ad4fd702fe4e)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4/lib/rspamd/libtorch.so
shrinking /nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4/lib/rspamd/libTH.so
shrinking /nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4/lib/rspamd/libTHNN.so
shrinking /nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4/lib/rspamd/libdecisiontree.so
gzipping man pages under /nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4/lib  /nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4/bin
patching script interpreter paths in /nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4
/nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/vawc9a89l53mf05yq0k1910q7dakd99w-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/fs1iapqgk83ww7m15a6cvfbry5cp0j57-rspamd-1.7.4...
```
