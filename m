From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: 1.7.8 -> 1.8.1
Date: Wed, 28 Feb 2018 10:02:01 +0000
Message-ID: <35970.c369188888@nixpkgs.nixlore.dev>
In-Reply-To: <35970@nixpkgs.nixlore.dev>
References: <35970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35970#issuecomment-369188888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35970&attempt_id=6c9865f4-1ddf-45a1-a095-2686dce2dfc7)

Partial log (click to expand)
```
shrinking /nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310/bin/clickhouse-zookeeper-cli
shrinking /nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310/bin/config-processor
shrinking /nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310/bin/clickhouse
shrinking /nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310/bin/clickhouse-compressor
shrinking /nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310/lib/libclickhouse.so.1.1.54310
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310/lib  /nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310/bin 
patching script interpreter paths in /nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310
checking for references to /tmp/nix-build-clickhouse-1.1.54310.drv-0 in /nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310...
/nix/store/hv639xfnd10nka87n5kvqrgqkxnhybv5-clickhouse-1.1.54310
```
