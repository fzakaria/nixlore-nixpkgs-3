From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.5 -> 1.6
Date: Sun, 22 Jul 2018 04:06:24 +0000
Message-ID: <43953.c406839570@nixpkgs.nixlore.dev>
In-Reply-To: <43953@nixpkgs.nixlore.dev>
References: <43953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43953#issuecomment-406839570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43953&attempt_id=91777b9f-fd25-4945-8856-be13a79ad252)

Attempted: autorandr

Partial log (click to expand)
```
    udevadm control --reload-rules

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0qwp4ipmipaglkzgxf5zzhv796cwga75-autorandr-1.6
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qwp4ipmipaglkzgxf5zzhv796cwga75-autorandr-1.6/lib  /nix/store/0qwp4ipmipaglkzgxf5zzhv796cwga75-autorandr-1.6/bin
patching script interpreter paths in /nix/store/0qwp4ipmipaglkzgxf5zzhv796cwga75-autorandr-1.6
/nix/store/0qwp4ipmipaglkzgxf5zzhv796cwga75-autorandr-1.6/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/dn3lkiwcd63r26cq9k5v3vpimn5dw8sl-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/0qwp4ipmipaglkzgxf5zzhv796cwga75-autorandr-1.6...
/nix/store/0qwp4ipmipaglkzgxf5zzhv796cwga75-autorandr-1.6
```
