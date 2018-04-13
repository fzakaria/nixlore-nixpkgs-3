From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update shadowsocks-libuv and add shadowsocks service
Date: Fri, 13 Apr 2018 10:52:41 +0000
Message-ID: <38896.c381099743@nixpkgs.nixlore.dev>
In-Reply-To: <38896@nixpkgs.nixlore.dev>
References: <38896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38896#issuecomment-381099743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38896&attempt_id=7aeb89d0-c308-4447-8c53-378a54e2c517)

Attempted: shadowsocks-libev

Partial log (click to expand)
```
shrinking /nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3/lib/libshadowsocks-libev.so
shrinking /nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3/lib/libbloom.so
shrinking /nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3/lib/libcork.so
shrinking /nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3/lib/libipset.so
gzipping man pages under /nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3/lib  /nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3/bin 
patching script interpreter paths in /nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3
checking for references to /build in /nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3...
/nix/store/1pvy3nd7bf307b8myrybw59syj6kr8m3-shadowsocks-libev-3.1.3
```
