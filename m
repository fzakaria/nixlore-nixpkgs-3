From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.12.0 -> 0.12.3
Date: Mon, 01 Oct 2018 15:27:11 +0000
Message-ID: <47599.c425950073@nixpkgs.nixlore.dev>
In-Reply-To: <47599@nixpkgs.nixlore.dev>
References: <47599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47599#issuecomment-425950073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47599&attempt_id=b6f10efe-ce95-4972-8b06-205617227eec)

Attempted: kitty

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yk2zqwbi1i4d704na98d4xbn38z49b9x-kitty-0.12.3/lib  /nix/store/yk2zqwbi1i4d704na98d4xbn38z49b9x-kitty-0.12.3/bin
patching script interpreter paths in /nix/store/yk2zqwbi1i4d704na98d4xbn38z49b9x-kitty-0.12.3
/nix/store/yk2zqwbi1i4d704na98d4xbn38z49b9x-kitty-0.12.3/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/965nqm136r3b11s4qv2kxflzm0czpjrk-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/yk2zqwbi1i4d704na98d4xbn38z49b9x-kitty-0.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/r5glps6fj13adj3asay0bdy1s293a577-kitty-0.12.3-terminfo
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/r5glps6fj13adj3asay0bdy1s293a577-kitty-0.12.3-terminfo
checking for references to /build in /nix/store/r5glps6fj13adj3asay0bdy1s293a577-kitty-0.12.3-terminfo...
/nix/store/yk2zqwbi1i4d704na98d4xbn38z49b9x-kitty-0.12.3
```
