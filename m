From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.7.6 -> 2.8.4
Date: Tue, 27 Feb 2018 05:36:11 +0000
Message-ID: <35770.c368753375@nixpkgs.nixlore.dev>
In-Reply-To: <35770@nixpkgs.nixlore.dev>
References: <35770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35770#issuecomment-368753375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35770&attempt_id=9b28c652-20bd-405e-8d84-906a48de6343)

Partial log (click to expand)
```
-- Installing: /nix/store/6gph6k0kqm5v1hln5pvqhjbj9hln56f7-libcouchbase-2.8.4/include/libcouchbase/libevent_io_opts.h
-- Installing: /nix/store/6gph6k0kqm5v1hln5pvqhjbj9hln56f7-libcouchbase-2.8.4/lib/libcouchbase_libevent.dylib
-- Installing: /nix/store/6gph6k0kqm5v1hln5pvqhjbj9hln56f7-libcouchbase-2.8.4/include/libcouchbase/libev_io_opts.h
-- Installing: /nix/store/6gph6k0kqm5v1hln5pvqhjbj9hln56f7-libcouchbase-2.8.4/include/libcouchbase/select_io_opts.h
post-installation fixup
gzipping man pages under /nix/store/6gph6k0kqm5v1hln5pvqhjbj9hln56f7-libcouchbase-2.8.4/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6gph6k0kqm5v1hln5pvqhjbj9hln56f7-libcouchbase-2.8.4/lib  /nix/store/6gph6k0kqm5v1hln5pvqhjbj9hln56f7-libcouchbase-2.8.4/bin
patching script interpreter paths in /nix/store/6gph6k0kqm5v1hln5pvqhjbj9hln56f7-libcouchbase-2.8.4
/nix/store/6gph6k0kqm5v1hln5pvqhjbj9hln56f7-libcouchbase-2.8.4
```
