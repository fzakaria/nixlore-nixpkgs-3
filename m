From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.14.51 -> 0.14.52
Date: Thu, 08 Nov 2018 19:56:23 +0000
Message-ID: <49934.c437134676@nixpkgs.nixlore.dev>
In-Reply-To: <49934@nixpkgs.nixlore.dev>
References: <49934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49934#issuecomment-437134676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49934&attempt_id=88f7ab2b-afec-4597-9919-e70bcdc3b392)

Attempted: syncthing

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gqxvlnlz9aqllaspbnb3k3ivfnd2s8hm-syncthing-0.14.52
shrinking /nix/store/gqxvlnlz9aqllaspbnb3k3ivfnd2s8hm-syncthing-0.14.52/bin/syncthing
gzipping man pages under /nix/store/gqxvlnlz9aqllaspbnb3k3ivfnd2s8hm-syncthing-0.14.52/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gqxvlnlz9aqllaspbnb3k3ivfnd2s8hm-syncthing-0.14.52/lib  /nix/store/gqxvlnlz9aqllaspbnb3k3ivfnd2s8hm-syncthing-0.14.52/bin
patching script interpreter paths in /nix/store/gqxvlnlz9aqllaspbnb3k3ivfnd2s8hm-syncthing-0.14.52
checking for references to /build in /nix/store/gqxvlnlz9aqllaspbnb3k3ivfnd2s8hm-syncthing-0.14.52...
/nix/store/gqxvlnlz9aqllaspbnb3k3ivfnd2s8hm-syncthing-0.14.52
```
