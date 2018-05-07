From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.6 -> 2.8.7
Date: Mon, 07 May 2018 09:13:23 +0000
Message-ID: <40088.c387006943@nixpkgs.nixlore.dev>
In-Reply-To: <40088@nixpkgs.nixlore.dev>
References: <40088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40088#issuecomment-387006943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40088&attempt_id=1ace20a5-9137-48b7-9625-7d5dc5403fd3)

Attempted: libcouchbase

Partial log (click to expand)
```
-- Installing: /nix/store/n58r30qsv49c47800l5lq4azr1105cab-libcouchbase-2.8.7/include/libcouchbase/libevent_io_opts.h
-- Installing: /nix/store/n58r30qsv49c47800l5lq4azr1105cab-libcouchbase-2.8.7/lib/libcouchbase_libevent.dylib
-- Installing: /nix/store/n58r30qsv49c47800l5lq4azr1105cab-libcouchbase-2.8.7/include/libcouchbase/libev_io_opts.h
-- Installing: /nix/store/n58r30qsv49c47800l5lq4azr1105cab-libcouchbase-2.8.7/include/libcouchbase/select_io_opts.h
post-installation fixup
gzipping man pages under /nix/store/n58r30qsv49c47800l5lq4azr1105cab-libcouchbase-2.8.7/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n58r30qsv49c47800l5lq4azr1105cab-libcouchbase-2.8.7/lib  /nix/store/n58r30qsv49c47800l5lq4azr1105cab-libcouchbase-2.8.7/bin
patching script interpreter paths in /nix/store/n58r30qsv49c47800l5lq4azr1105cab-libcouchbase-2.8.7
/nix/store/n58r30qsv49c47800l5lq4azr1105cab-libcouchbase-2.8.7
```
