From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-protocol: 0.12.13 -> 0.12.14
Date: Sun, 17 Jun 2018 16:00:13 +0000
Message-ID: <41962.c397888411@nixpkgs.nixlore.dev>
In-Reply-To: <41962@nixpkgs.nixlore.dev>
References: <41962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41962#issuecomment-397888411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41962&attempt_id=6315f7c9-82c5-493d-a0bd-9a795fe8170f)

Attempted: spice-gtk

Partial log (click to expand)
```
gzipping man pages under /nix/store/73s76nvv7nwjrpmrcnijipnr423h3k4f-spice-gtk-0.34/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/73s76nvv7nwjrpmrcnijipnr423h3k4f-spice-gtk-0.34/lib  /nix/store/73s76nvv7nwjrpmrcnijipnr423h3k4f-spice-gtk-0.34/bin
patching script interpreter paths in /nix/store/73s76nvv7nwjrpmrcnijipnr423h3k4f-spice-gtk-0.34
checking for references to /build in /nix/store/73s76nvv7nwjrpmrcnijipnr423h3k4f-spice-gtk-0.34...
shrinking RPATHs of ELF executables and libraries in /nix/store/xlkqwazc2k17jahm6vqsxx9wmqn3nvkp-spice-gtk-0.34-dev
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xlkqwazc2k17jahm6vqsxx9wmqn3nvkp-spice-gtk-0.34-dev/lib
patching script interpreter paths in /nix/store/xlkqwazc2k17jahm6vqsxx9wmqn3nvkp-spice-gtk-0.34-dev
checking for references to /build in /nix/store/xlkqwazc2k17jahm6vqsxx9wmqn3nvkp-spice-gtk-0.34-dev...
```
