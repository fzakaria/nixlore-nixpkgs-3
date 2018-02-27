From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiodbc: 3.52.8 -> 3.52.12
Date: Tue, 27 Feb 2018 05:42:52 +0000
Message-ID: <35777.c368754427@nixpkgs.nixlore.dev>
In-Reply-To: <35777@nixpkgs.nixlore.dev>
References: <35777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35777#issuecomment-368754427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35777&attempt_id=58ce1d92-6690-4ee0-9ce4-16766903f8dc)

Partial log (click to expand)
```
shrinking /nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12/bin/iodbctest
shrinking /nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12/lib/libiodbc.so.2.1.25
shrinking /nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12/lib/libiodbcinst.so.2.1.25
gzipping man pages under /nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12/lib  /nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12/bin
patching script interpreter paths in /nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12
/nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12/bin/iodbc-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12...
/nix/store/vk9k2g11rmff2k6cigh2arh0ykqhizhb-libiodbc-3.52.12
```
