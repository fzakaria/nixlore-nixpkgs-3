From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.0 -> 2.9.2
Date: Sun, 24 Jun 2018 05:56:49 +0000
Message-ID: <42493.c399731704@nixpkgs.nixlore.dev>
In-Reply-To: <42493@nixpkgs.nixlore.dev>
References: <42493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42493#issuecomment-399731704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42493&attempt_id=faa52f48-42da-4d8c-b56c-5b15387bc9a9)

Attempted: libcouchbase

Partial log (click to expand)
```
-- Installing: /nix/store/sqrzybv3qpv89zr99zgq4f9qzybi2kys-libcouchbase-2.9.2/include/libcouchbase/libevent_io_opts.h
-- Installing: /nix/store/sqrzybv3qpv89zr99zgq4f9qzybi2kys-libcouchbase-2.9.2/lib/libcouchbase_libevent.dylib
-- Installing: /nix/store/sqrzybv3qpv89zr99zgq4f9qzybi2kys-libcouchbase-2.9.2/include/libcouchbase/libev_io_opts.h
-- Installing: /nix/store/sqrzybv3qpv89zr99zgq4f9qzybi2kys-libcouchbase-2.9.2/include/libcouchbase/select_io_opts.h
post-installation fixup
gzipping man pages under /nix/store/sqrzybv3qpv89zr99zgq4f9qzybi2kys-libcouchbase-2.9.2/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqrzybv3qpv89zr99zgq4f9qzybi2kys-libcouchbase-2.9.2/lib  /nix/store/sqrzybv3qpv89zr99zgq4f9qzybi2kys-libcouchbase-2.9.2/bin
patching script interpreter paths in /nix/store/sqrzybv3qpv89zr99zgq4f9qzybi2kys-libcouchbase-2.9.2
/nix/store/sqrzybv3qpv89zr99zgq4f9qzybi2kys-libcouchbase-2.9.2
```
