From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 3.0.0 -> 3.0.1
Date: Thu, 20 Sep 2018 17:52:04 +0000
Message-ID: <47020.c423274925@nixpkgs.nixlore.dev>
In-Reply-To: <47020@nixpkgs.nixlore.dev>
References: <47020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47020#issuecomment-423274925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47020&attempt_id=8743355b-bac4-4f00-bc87-e445857019c1)

Attempted: libwebsockets

Partial log (click to expand)
```
shrinking /nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1/bin/libwebsockets-test-client
shrinking /nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1/bin/libwebsockets-test-server-extpoll
shrinking /nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1/bin/libwebsockets-test-fuzxy
shrinking /nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1/bin/libwebsockets-test-server
shrinking /nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1/lib/libwebsockets.so.13
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1/lib  /nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1/bin
patching script interpreter paths in /nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1
checking for references to /build in /nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1...
/nix/store/f85hdcrifr4c5qfj1m8cpb5d4jnhfydk-libwebsockets-3.0.1
```
