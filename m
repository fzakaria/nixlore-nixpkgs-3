From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 131 -> 1.8.2
Date: Sat, 09 Jun 2018 06:43:26 +0000
Message-ID: <41293.c395945333@nixpkgs.nixlore.dev>
In-Reply-To: <41293@nixpkgs.nixlore.dev>
References: <41293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41293#issuecomment-395945333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41293&attempt_id=9e7a3a66-f3f6-49c9-84d6-74e602fd74e8)

Attempted: spice, qemu

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/nz8kab018apf026m7jmcfidcqdkq43n1-SDL2-2.0.8
checking for references to /build in /nix/store/nz8kab018apf026m7jmcfidcqdkq43n1-SDL2-2.0.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/ifzw9sgycp0qnh84jp5kqafpx0cnv4bq-SDL2-2.0.8-dev
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ifzw9sgycp0qnh84jp5kqafpx0cnv4bq-SDL2-2.0.8-dev/lib  /nix/store/ifzw9sgycp0qnh84jp5kqafpx0cnv4bq-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/ifzw9sgycp0qnh84jp5kqafpx0cnv4bq-SDL2-2.0.8-dev
/nix/store/ifzw9sgycp0qnh84jp5kqafpx0cnv4bq-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ifzw9sgycp0qnh84jp5kqafpx0cnv4bq-SDL2-2.0.8-dev...
cannot build derivation '/nix/store/5wvd03x8h169iyvfv5s7dyhi3kak44nd-qemu-2.12.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5wvd03x8h169iyvfv5s7dyhi3kak44nd-qemu-2.12.0.drv', '/nix/store/r31p2ip5517fvc2101c7cjxh3qrcvhnm-spice-0.13.3.drv' failed
```
