From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.14.51 -> 0.14.52
Date: Thu, 08 Nov 2018 19:55:47 +0000
Message-ID: <49934.c437134460@nixpkgs.nixlore.dev>
In-Reply-To: <49934@nixpkgs.nixlore.dev>
References: <49934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49934#issuecomment-437134460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49934&attempt_id=192bbd9e-bb6a-4e2b-a129-94e016189d10)

Attempted: syncthing

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cj9fsi9mi9ajvbmcgvlyzm9mafbykm1l-syncthing-0.14.52
shrinking /nix/store/cj9fsi9mi9ajvbmcgvlyzm9mafbykm1l-syncthing-0.14.52/bin/syncthing
gzipping man pages under /nix/store/cj9fsi9mi9ajvbmcgvlyzm9mafbykm1l-syncthing-0.14.52/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cj9fsi9mi9ajvbmcgvlyzm9mafbykm1l-syncthing-0.14.52/lib  /nix/store/cj9fsi9mi9ajvbmcgvlyzm9mafbykm1l-syncthing-0.14.52/bin
patching script interpreter paths in /nix/store/cj9fsi9mi9ajvbmcgvlyzm9mafbykm1l-syncthing-0.14.52
checking for references to /build in /nix/store/cj9fsi9mi9ajvbmcgvlyzm9mafbykm1l-syncthing-0.14.52...
/nix/store/cj9fsi9mi9ajvbmcgvlyzm9mafbykm1l-syncthing-0.14.52
```
