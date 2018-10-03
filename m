From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.4 -> 2.9.5
Date: Wed, 03 Oct 2018 15:36:53 +0000
Message-ID: <47772.c426683773@nixpkgs.nixlore.dev>
In-Reply-To: <47772@nixpkgs.nixlore.dev>
References: <47772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47772#issuecomment-426683773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47772&attempt_id=4db92b3c-55b3-4db1-94ed-bf79d2d36fda)

Attempted: libcouchbase

Partial log (click to expand)
```
-- Installing: /nix/store/07bxinm697cj9v49h3smw9g42zi3w6q7-libcouchbase-2.9.5/include/libcouchbase/libevent_io_opts.h
-- Installing: /nix/store/07bxinm697cj9v49h3smw9g42zi3w6q7-libcouchbase-2.9.5/lib/libcouchbase_libevent.dylib
-- Installing: /nix/store/07bxinm697cj9v49h3smw9g42zi3w6q7-libcouchbase-2.9.5/include/libcouchbase/libev_io_opts.h
-- Installing: /nix/store/07bxinm697cj9v49h3smw9g42zi3w6q7-libcouchbase-2.9.5/include/libcouchbase/select_io_opts.h
post-installation fixup
gzipping man pages under /nix/store/07bxinm697cj9v49h3smw9g42zi3w6q7-libcouchbase-2.9.5/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/07bxinm697cj9v49h3smw9g42zi3w6q7-libcouchbase-2.9.5/lib  /nix/store/07bxinm697cj9v49h3smw9g42zi3w6q7-libcouchbase-2.9.5/bin
patching script interpreter paths in /nix/store/07bxinm697cj9v49h3smw9g42zi3w6q7-libcouchbase-2.9.5
/nix/store/07bxinm697cj9v49h3smw9g42zi3w6q7-libcouchbase-2.9.5
```
