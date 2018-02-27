From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbson: 1.8.0 -> 1.9.2
Date: Tue, 27 Feb 2018 11:56:16 +0000
Message-ID: <35758.c368850343@nixpkgs.nixlore.dev>
In-Reply-To: <35758@nixpkgs.nixlore.dev>
References: <35758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35758#issuecomment-368850343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35758&attempt_id=2bebb4a3-7346-4757-9628-628fe85e4c3b)

Partial log (click to expand)
```
shrinking /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0/lib/collectd/write_tsdb.so
shrinking /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0/lib/libcollectdclient.so.1.1.0
gzipping man pages under /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0/lib  /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0/bin  /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0/sbin 
patching script interpreter paths in /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0
checking for references to /tmp/nix-build-collectd-5.8.0.drv-0 in /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0...
moving /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0/sbin/* to /nix/store/h74lgqv4akj2lv2pp7b0lsqpxn4641kq-collectd-5.8.0/bin
building path(s) ‘/nix/store/sg04hdi20rgb3smzz7hp38xq93dnvqmz-collectd-data-5.8.0’
installing
```
