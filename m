From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnstat: 1.17 -> 1.18
Date: Thu, 15 Mar 2018 19:40:03 +0000
Message-ID: <37140.c373498711@nixpkgs.nixlore.dev>
In-Reply-To: <37140@nixpkgs.nixlore.dev>
References: <37140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37140#issuecomment-373498711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37140&attempt_id=405a42b9-9b0a-4249-ad84-d3e2f0cba20b)

Attempted: vnstat

Partial log (click to expand)
```
shrinking /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18/sbin/vnstatd
shrinking /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18/bin/vnstati
shrinking /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18/bin/vnstat
gzipping man pages under /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18/bin  /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18/sbin
patching script interpreter paths in /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18
checking for references to /build in /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18...
moving /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18/sbin/* to /nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18/bin
/nix/store/ib9fcgf6069fi5zcswwqxxl376m5va33-vnstat-1.18
```
