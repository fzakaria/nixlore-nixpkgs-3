From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 3.0.0 -> 3.0.1
Date: Thu, 20 Sep 2018 17:50:36 +0000
Message-ID: <47020.c423274465@nixpkgs.nixlore.dev>
In-Reply-To: <47020@nixpkgs.nixlore.dev>
References: <47020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47020#issuecomment-423274465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47020&attempt_id=53835e24-52ef-4220-b259-b30bee6af381)

Attempted: libwebsockets

Partial log (click to expand)
```
shrinking /nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1/bin/libwebsockets-test-server-extpoll
shrinking /nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1/bin/libwebsockets-test-server
shrinking /nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1/bin/libwebsockets-test-client
shrinking /nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1/bin/libwebsockets-test-fuzxy
shrinking /nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1/lib/libwebsockets.so.13
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1/lib  /nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1/bin
patching script interpreter paths in /nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1
checking for references to /build in /nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1...
/nix/store/9rv6bvzig8zpcf5sg43z7yn39bcr3vwn-libwebsockets-3.0.1
```
