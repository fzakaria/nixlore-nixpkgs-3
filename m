From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.7 -> 2.9.0
Date: Sat, 26 May 2018 20:51:32 +0000
Message-ID: <41113.c392287416@nixpkgs.nixlore.dev>
In-Reply-To: <41113@nixpkgs.nixlore.dev>
References: <41113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41113#issuecomment-392287416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41113&attempt_id=93aa7d90-0e30-4edb-8106-a21ff76a5768)

Attempted: libcouchbase

Partial log (click to expand)
```
-- Installing: /nix/store/y575lajf0mv4wrrwcj07afgmfgan3xnj-libcouchbase-2.9.0/include/libcouchbase/libevent_io_opts.h
-- Installing: /nix/store/y575lajf0mv4wrrwcj07afgmfgan3xnj-libcouchbase-2.9.0/lib/libcouchbase_libevent.dylib
-- Installing: /nix/store/y575lajf0mv4wrrwcj07afgmfgan3xnj-libcouchbase-2.9.0/include/libcouchbase/libev_io_opts.h
-- Installing: /nix/store/y575lajf0mv4wrrwcj07afgmfgan3xnj-libcouchbase-2.9.0/include/libcouchbase/select_io_opts.h
post-installation fixup
gzipping man pages under /nix/store/y575lajf0mv4wrrwcj07afgmfgan3xnj-libcouchbase-2.9.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y575lajf0mv4wrrwcj07afgmfgan3xnj-libcouchbase-2.9.0/lib  /nix/store/y575lajf0mv4wrrwcj07afgmfgan3xnj-libcouchbase-2.9.0/bin
patching script interpreter paths in /nix/store/y575lajf0mv4wrrwcj07afgmfgan3xnj-libcouchbase-2.9.0
/nix/store/y575lajf0mv4wrrwcj07afgmfgan3xnj-libcouchbase-2.9.0
```
