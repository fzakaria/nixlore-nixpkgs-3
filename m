From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upower: 0.99.7 -> 0.99.9, lock down service
Date: Mon, 29 Oct 2018 13:37:11 +0000
Message-ID: <49395.c433912369@nixpkgs.nixlore.dev>
In-Reply-To: <49395@nixpkgs.nixlore.dev>
References: <49395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49395#issuecomment-433912369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49395&attempt_id=6cedcab0-7433-4d16-814c-761372290e1d)

Attempted: upower

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9
shrinking /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9/bin/upower
shrinking /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9/libexec/upowerd
shrinking /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9/lib/libupower-glib.so.3.0.1
gzipping man pages under /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9/lib  /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9/libexec  /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9/bin
patching script interpreter paths in /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9
checking for references to /build in /nix/store/14bsip6847shn9jr7g4v9kz8xz5ry4pn-upower-0.99.9...
```
