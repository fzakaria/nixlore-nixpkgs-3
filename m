From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 2.4.1 -> 2.4.2
Date: Thu, 15 Mar 2018 02:35:30 +0000
Message-ID: <37055.c373240874@nixpkgs.nixlore.dev>
In-Reply-To: <37055@nixpkgs.nixlore.dev>
References: <37055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37055#issuecomment-373240874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37055&attempt_id=26f15611-d546-4b4b-b778-eafb5c42d9ae)

Attempted: libwebsockets

Partial log (click to expand)
```
shrinking /nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2/bin/libwebsockets-test-server-extpoll
shrinking /nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2/bin/libwebsockets-test-server-libuv
shrinking /nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2/bin/libwebsockets-test-fuzxy
shrinking /nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2/bin/libwebsockets-test-server
shrinking /nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2/lib/libwebsockets.so.12
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2/lib  /nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2/bin
patching script interpreter paths in /nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2
checking for references to /build in /nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2...
/nix/store/6nm01ygxkl4bg43aavnyicabwg73xsi0-libwebsockets-2.4.2
```
