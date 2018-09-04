From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.11.3 -> 0.12.0
Date: Tue, 04 Sep 2018 21:43:16 +0000
Message-ID: <46067.c418527886@nixpkgs.nixlore.dev>
In-Reply-To: <46067@nixpkgs.nixlore.dev>
References: <46067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46067#issuecomment-418527886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46067&attempt_id=ad48e5af-1a81-480d-a878-8ff79771466b)

Attempted: kitty

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xj8nvxjfhkrxyw9cdkqb5h31vg50617s-kitty-0.12.0/lib  /nix/store/xj8nvxjfhkrxyw9cdkqb5h31vg50617s-kitty-0.12.0/bin
patching script interpreter paths in /nix/store/xj8nvxjfhkrxyw9cdkqb5h31vg50617s-kitty-0.12.0
/nix/store/xj8nvxjfhkrxyw9cdkqb5h31vg50617s-kitty-0.12.0/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/xj8nvxjfhkrxyw9cdkqb5h31vg50617s-kitty-0.12.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/cmiqmq73qwa2j1gj001m3q3icdfcb7nr-kitty-0.12.0-terminfo
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cmiqmq73qwa2j1gj001m3q3icdfcb7nr-kitty-0.12.0-terminfo
checking for references to /build in /nix/store/cmiqmq73qwa2j1gj001m3q3icdfcb7nr-kitty-0.12.0-terminfo...
/nix/store/xj8nvxjfhkrxyw9cdkqb5h31vg50617s-kitty-0.12.0
```
