From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zopfli: 1.0.1 -> 1.0.2
Date: Wed, 08 Aug 2018 21:38:26 +0000
Message-ID: <44769.c411560984@nixpkgs.nixlore.dev>
In-Reply-To: <44769@nixpkgs.nixlore.dev>
References: <44769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44769#issuecomment-411560984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44769&attempt_id=8c8e6316-c8ff-472c-a2d3-561df8d46276)

Attempted: zopfli

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2
shrinking /nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2/bin/zopflipng
shrinking /nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2/bin/zopfli
shrinking /nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2/lib/libzopfli.so.1.0.1
shrinking /nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2/lib/libzopflipng.so.1.0.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2/lib  /nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2/bin
patching script interpreter paths in /nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2
checking for references to /build in /nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2...
/nix/store/vw03kjxdg5sn34f1q1hfy2gs62iyzk92-zopfli-1.0.2
```
