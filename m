From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: 3.3.0 -> 3.3.2
Date: Wed, 18 Jul 2018 22:15:52 +0000
Message-ID: <43771.c406091467@nixpkgs.nixlore.dev>
In-Reply-To: <43771@nixpkgs.nixlore.dev>
References: <43771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43771#issuecomment-406091467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43771&attempt_id=c13467af-b0c3-4fb3-9fc1-f0ab0489ad32)

Attempted: guake

Partial log (click to expand)
```
Wrapping program /nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2/bin/guake-toggle
Wrapping program /nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2/lib  /nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2/bin
patching script interpreter paths in /nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2
checking for references to /build in /nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2...
wrapping `/nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2/bin/.guake-wrapped'...
wrapping `/nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2/bin/.guake-toggle-wrapped'...
/nix/store/ibq8f5qbh80hafb2jz9m5j52gdk1lzds-guake-3.3.2
```
