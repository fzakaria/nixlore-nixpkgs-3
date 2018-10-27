From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.5 -> 2.10.0
Date: Sat, 27 Oct 2018 14:58:34 +0000
Message-ID: <49271.c433627821@nixpkgs.nixlore.dev>
In-Reply-To: <49271@nixpkgs.nixlore.dev>
References: <49271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49271#issuecomment-433627821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49271&attempt_id=484b3d08-1a78-4fa2-9f00-c9a902fa3bb5)

Attempted: libcouchbase

Partial log (click to expand)
```
-- Installing: /nix/store/graxnbq01njpzjbn60dmq01y0a94i8f9-libcouchbase-2.10.0/include/libcouchbase/libevent_io_opts.h
-- Installing: /nix/store/graxnbq01njpzjbn60dmq01y0a94i8f9-libcouchbase-2.10.0/lib/libcouchbase_libevent.dylib
-- Installing: /nix/store/graxnbq01njpzjbn60dmq01y0a94i8f9-libcouchbase-2.10.0/include/libcouchbase/libev_io_opts.h
-- Installing: /nix/store/graxnbq01njpzjbn60dmq01y0a94i8f9-libcouchbase-2.10.0/include/libcouchbase/select_io_opts.h
post-installation fixup
gzipping man pages under /nix/store/graxnbq01njpzjbn60dmq01y0a94i8f9-libcouchbase-2.10.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/graxnbq01njpzjbn60dmq01y0a94i8f9-libcouchbase-2.10.0/lib  /nix/store/graxnbq01njpzjbn60dmq01y0a94i8f9-libcouchbase-2.10.0/bin
patching script interpreter paths in /nix/store/graxnbq01njpzjbn60dmq01y0a94i8f9-libcouchbase-2.10.0
/nix/store/graxnbq01njpzjbn60dmq01y0a94i8f9-libcouchbase-2.10.0
```
