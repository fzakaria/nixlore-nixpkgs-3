From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 0.8.5 -> 0.8.6
Date: Mon, 26 Feb 2018 05:55:45 +0000
Message-ID: <35615.c368397927@nixpkgs.nixlore.dev>
In-Reply-To: <35615@nixpkgs.nixlore.dev>
References: <35615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35615#issuecomment-368397927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35615&attempt_id=a2c02f0b-3f1d-4cac-b744-cf1d8e0f4695)

Partial log (click to expand)
```
shrinking /nix/store/mx4326rxz1lk0aqd1690xlwwpisdygj9-drumkv1-0.8.6/lib/lv2/drumkv1.lv2/drumkv1.so
shrinking /nix/store/mx4326rxz1lk0aqd1690xlwwpisdygj9-drumkv1-0.8.6/lib/lv2/drumkv1.lv2/drumkv1_ui.so
shrinking /nix/store/mx4326rxz1lk0aqd1690xlwwpisdygj9-drumkv1-0.8.6/lib/libdrumkv1.so.0.8.6
gzipping man pages under /nix/store/mx4326rxz1lk0aqd1690xlwwpisdygj9-drumkv1-0.8.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mx4326rxz1lk0aqd1690xlwwpisdygj9-drumkv1-0.8.6/lib  /nix/store/mx4326rxz1lk0aqd1690xlwwpisdygj9-drumkv1-0.8.6/bin 
patching script interpreter paths in /nix/store/mx4326rxz1lk0aqd1690xlwwpisdygj9-drumkv1-0.8.6
checking for references to /tmp/nix-build-drumkv1-0.8.6.drv-0 in /nix/store/mx4326rxz1lk0aqd1690xlwwpisdygj9-drumkv1-0.8.6...
postPatchMkspecs
/nix/store/mx4326rxz1lk0aqd1690xlwwpisdygj9-drumkv1-0.8.6
```
