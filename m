From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gucharmap: 10.0.3 -> 10.0.4
Date: Fri, 16 Mar 2018 20:58:53 +0000
Message-ID: <37197.c373843275@nixpkgs.nixlore.dev>
In-Reply-To: <37197@nixpkgs.nixlore.dev>
References: <37197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37197#issuecomment-373843275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37197&attempt_id=ad600f62-3f26-463f-acbf-7221e1005e68)

Attempted: gucharmap

Partial log (click to expand)
```
Wrapping program /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4/bin/gucharmap
Wrapping program /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4/bin/charmap
Wrapping program /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4/bin/gnome-character-map
shrinking RPATHs of ELF executables and libraries in /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4
shrinking /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4/bin/.gucharmap-wrapped
shrinking /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4/lib/libgucharmap_2_90.so.7.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4/lib  /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4/bin 
patching script interpreter paths in /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4
checking for references to /tmp/nix-build-gucharmap-10.0.4.drv-0 in /nix/store/mi8hq7pnjic1fxkavf8ach6khklkvdxs-gucharmap-10.0.4...
```
