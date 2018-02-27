From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 2.3.0 -> 2.4.1
Date: Tue, 27 Feb 2018 06:16:43 +0000
Message-ID: <35815.c368759756@nixpkgs.nixlore.dev>
In-Reply-To: <35815@nixpkgs.nixlore.dev>
References: <35815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35815#issuecomment-368759756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35815&attempt_id=22949201-fa8d-4b50-887c-df2625ec6ce6)

Partial log (click to expand)
```
shrinking /nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1/bin/libwebsockets-test-server-extpoll
shrinking /nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1/bin/libwebsockets-test-server-libuv
shrinking /nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1/bin/libwebsockets-test-fuzxy
shrinking /nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1/bin/libwebsockets-test-server
shrinking /nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1/lib/libwebsockets.so.12
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1/lib  /nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1/bin
patching script interpreter paths in /nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1
checking for references to /build in /nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1...
/nix/store/b8wxyq3ag5hj9dlf44vhj1yq07jwfys6-libwebsockets-2.4.1
```
