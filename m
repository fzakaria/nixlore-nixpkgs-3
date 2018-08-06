From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duktape: 2.2.1 -> 2.3.0
Date: Mon, 06 Aug 2018 11:49:10 +0000
Message-ID: <44551.c410682030@nixpkgs.nixlore.dev>
In-Reply-To: <44551@nixpkgs.nixlore.dev>
References: <44551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44551#issuecomment-410682030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44551&attempt_id=74974732-47e3-4174-871f-9ad89e95bbc2)

Attempted: duktape

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8lzagplvlfjvp2k9p589vlcsh7pqw3sm-duktape-2.3.0
shrinking /nix/store/8lzagplvlfjvp2k9p589vlcsh7pqw3sm-duktape-2.3.0/bin/duk
shrinking /nix/store/8lzagplvlfjvp2k9p589vlcsh7pqw3sm-duktape-2.3.0/lib/libduktaped.so.203.20300
shrinking /nix/store/8lzagplvlfjvp2k9p589vlcsh7pqw3sm-duktape-2.3.0/lib/libduktape.so.203.20300
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lzagplvlfjvp2k9p589vlcsh7pqw3sm-duktape-2.3.0/lib  /nix/store/8lzagplvlfjvp2k9p589vlcsh7pqw3sm-duktape-2.3.0/bin
patching script interpreter paths in /nix/store/8lzagplvlfjvp2k9p589vlcsh7pqw3sm-duktape-2.3.0
checking for references to /build in /nix/store/8lzagplvlfjvp2k9p589vlcsh7pqw3sm-duktape-2.3.0...
/nix/store/8lzagplvlfjvp2k9p589vlcsh7pqw3sm-duktape-2.3.0
```
