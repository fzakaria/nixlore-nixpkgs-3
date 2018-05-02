From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remove godot_headers in favour of a dev output on godot
Date: Wed, 02 May 2018 10:53:35 +0000
Message-ID: <37992.c385938898@nixpkgs.nixlore.dev>
In-Reply-To: <37992@nixpkgs.nixlore.dev>
References: <37992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37992#issuecomment-385938898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37992&attempt_id=11f39023-1bd6-46b4-9782-d34660a263f8)

Attempted: godot

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0ij7mwrwf6msi1g7q9vgqkbqcis6jx64-godot-3.0.2-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0ij7mwrwf6msi1g7q9vgqkbqcis6jx64-godot-3.0.2-dev
checking for references to /build in /nix/store/0ij7mwrwf6msi1g7q9vgqkbqcis6jx64-godot-3.0.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/qx76c37gnqzchd3p9sbmccx4xmh6ncbx-godot-3.0.2-man
gzipping man pages under /nix/store/qx76c37gnqzchd3p9sbmccx4xmh6ncbx-godot-3.0.2-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qx76c37gnqzchd3p9sbmccx4xmh6ncbx-godot-3.0.2-man
checking for references to /build in /nix/store/qx76c37gnqzchd3p9sbmccx4xmh6ncbx-godot-3.0.2-man...
/nix/store/qgfv7yk6f4mpyd19ad31ihspwlf6lfxk-godot-3.0.2
```
