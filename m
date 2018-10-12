From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbox: init at 1.1.2
Date: Fri, 12 Oct 2018 14:08:09 +0000
Message-ID: <48261.c429338315@nixpkgs.nixlore.dev>
In-Reply-To: <48261@nixpkgs.nixlore.dev>
References: <48261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48261#issuecomment-429338315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48261&attempt_id=9bd052a7-9407-42e8-867c-be4dc1b2191a)

Attempted: termbox

Partial log (click to expand)
```
+ install /nix/store/3qvgxlnxpqlzpyzgw0rwb7070r6iidgv-termbox-1.1.2/nix/store/3qvgxlnxpqlzpyzgw0rwb7070r6iidgv-termbox-1.1.2/lib/libtermbox.so.1.0.0 (from build/src/libtermbox.so)
Waf: Leaving directory `/build/source/build'
'install' finished successfully (0.014s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3qvgxlnxpqlzpyzgw0rwb7070r6iidgv-termbox-1.1.2
shrinking /nix/store/3qvgxlnxpqlzpyzgw0rwb7070r6iidgv-termbox-1.1.2/nix/store/3qvgxlnxpqlzpyzgw0rwb7070r6iidgv-termbox-1.1.2/lib/libtermbox.so.1.0.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3qvgxlnxpqlzpyzgw0rwb7070r6iidgv-termbox-1.1.2
checking for references to /build in /nix/store/3qvgxlnxpqlzpyzgw0rwb7070r6iidgv-termbox-1.1.2...
/nix/store/3qvgxlnxpqlzpyzgw0rwb7070r6iidgv-termbox-1.1.2
```
