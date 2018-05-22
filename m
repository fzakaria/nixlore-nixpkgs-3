From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Freeciv: enable on darwin
Date: Tue, 22 May 2018 02:50:05 +0000
Message-ID: <40904.c390846136@nixpkgs.nixlore.dev>
In-Reply-To: <40904@nixpkgs.nixlore.dev>
References: <40904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40904#issuecomment-390846136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40904&attempt_id=43bb75aa-1f88-463b-8cf7-b37e85d8d06b)

Attempted: autojump, enet, freeciv, gtk2, nvidia-texture-tools, sfml, spidermonkey_38

The following builds were skipped because they don't evaluate on aarch64-linux: wireguard-go

Partial log (click to expand)
```
shrinking /nix/store/lw6jc3fp823nmikcsw9gsazy75zhvdad-freeciv-2.5.11/bin/freeciv-sdl
shrinking /nix/store/lw6jc3fp823nmikcsw9gsazy75zhvdad-freeciv-2.5.11/bin/freeciv-server
shrinking /nix/store/lw6jc3fp823nmikcsw9gsazy75zhvdad-freeciv-2.5.11/lib/libfreeciv-srv.so.0.0.0
shrinking /nix/store/lw6jc3fp823nmikcsw9gsazy75zhvdad-freeciv-2.5.11/lib/libfreeciv.so.0.0.0
gzipping man pages under /nix/store/lw6jc3fp823nmikcsw9gsazy75zhvdad-freeciv-2.5.11/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lw6jc3fp823nmikcsw9gsazy75zhvdad-freeciv-2.5.11/lib  /nix/store/lw6jc3fp823nmikcsw9gsazy75zhvdad-freeciv-2.5.11/bin
patching script interpreter paths in /nix/store/lw6jc3fp823nmikcsw9gsazy75zhvdad-freeciv-2.5.11
checking for references to /build in /nix/store/lw6jc3fp823nmikcsw9gsazy75zhvdad-freeciv-2.5.11...
[31;1merror:[0m build of '/nix/store/5z9r8p1ykppk1671r8j09vjcazwi0qyd-nvidia-texture-tools-2.1.0.drv' failed
```
