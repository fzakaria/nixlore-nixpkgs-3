From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.10.1 -> 0.11.2
Date: Thu, 05 Jul 2018 16:43:16 +0000
Message-ID: <43076.c402783679@nixpkgs.nixlore.dev>
In-Reply-To: <43076@nixpkgs.nixlore.dev>
References: <43076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43076#issuecomment-402783679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43076&attempt_id=2bf91e0a-a46c-4da9-9633-c3b56ba45340)

Attempted: kitty

Partial log (click to expand)
```
shrinking /nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2/lib/kitty/kitty/glfw-x11.so
shrinking /nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2/lib/kitty/kitty/glfw-wayland.so
shrinking /nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2/bin/.kitty-wrapped
gzipping man pages under /nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2/lib  /nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2/bin
patching script interpreter paths in /nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2
/nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2...
/nix/store/fg4g6c7bg2i8pj9k47saa4pl20fbhraj-kitty-0.11.2
```
