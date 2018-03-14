From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.4 -> 2.8.5
Date: Wed, 14 Mar 2018 22:27:12 +0000
Message-ID: <37032.c373195896@nixpkgs.nixlore.dev>
In-Reply-To: <37032@nixpkgs.nixlore.dev>
References: <37032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37032#issuecomment-373195896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37032&attempt_id=2d4fb306-5b1c-449b-9fe2-090b906542d6)

Attempted: libcouchbase

Partial log (click to expand)
```
-- Installing: /nix/store/pdvwydqlp795ral999syp08wbpqrg789-libcouchbase-2.8.5/include/libcouchbase/libevent_io_opts.h
-- Installing: /nix/store/pdvwydqlp795ral999syp08wbpqrg789-libcouchbase-2.8.5/lib/libcouchbase_libevent.dylib
-- Installing: /nix/store/pdvwydqlp795ral999syp08wbpqrg789-libcouchbase-2.8.5/include/libcouchbase/libev_io_opts.h
-- Installing: /nix/store/pdvwydqlp795ral999syp08wbpqrg789-libcouchbase-2.8.5/include/libcouchbase/select_io_opts.h
post-installation fixup
gzipping man pages under /nix/store/pdvwydqlp795ral999syp08wbpqrg789-libcouchbase-2.8.5/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdvwydqlp795ral999syp08wbpqrg789-libcouchbase-2.8.5/lib  /nix/store/pdvwydqlp795ral999syp08wbpqrg789-libcouchbase-2.8.5/bin
patching script interpreter paths in /nix/store/pdvwydqlp795ral999syp08wbpqrg789-libcouchbase-2.8.5
/nix/store/pdvwydqlp795ral999syp08wbpqrg789-libcouchbase-2.8.5
```
