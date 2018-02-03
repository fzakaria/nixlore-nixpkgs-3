From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.6.0 -> 0.7.1
Date: Sat, 03 Feb 2018 10:13:48 +0000
Message-ID: <34550.c362795633@nixpkgs.nixlore.dev>
In-Reply-To: <34550@nixpkgs.nixlore.dev>
References: <34550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34550#issuecomment-362795633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34550&attempt_id=85862fd8-38bd-458e-93a0-1ce9ef97dfcb)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f1mkw7zpj4w0zf4zzsk1rwp5zn838fig-kitty-0.7.1
shrinking /nix/store/f1mkw7zpj4w0zf4zzsk1rwp5zn838fig-kitty-0.7.1/bin/.kitty-wrapped
shrinking /nix/store/f1mkw7zpj4w0zf4zzsk1rwp5zn838fig-kitty-0.7.1/lib/kitty/kitty/glfw-x11.so
shrinking /nix/store/f1mkw7zpj4w0zf4zzsk1rwp5zn838fig-kitty-0.7.1/lib/kitty/kitty/fast_data_types.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1mkw7zpj4w0zf4zzsk1rwp5zn838fig-kitty-0.7.1/lib  /nix/store/f1mkw7zpj4w0zf4zzsk1rwp5zn838fig-kitty-0.7.1/bin 
patching script interpreter paths in /nix/store/f1mkw7zpj4w0zf4zzsk1rwp5zn838fig-kitty-0.7.1
checking for references to /tmp/nix-build-kitty-0.7.1.drv-0 in /nix/store/f1mkw7zpj4w0zf4zzsk1rwp5zn838fig-kitty-0.7.1...
/nix/store/f1mkw7zpj4w0zf4zzsk1rwp5zn838fig-kitty-0.7.1
```
