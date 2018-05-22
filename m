From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Freeciv: enable on darwin
Date: Tue, 22 May 2018 01:17:38 +0000
Message-ID: <40904.c390832378@nixpkgs.nixlore.dev>
In-Reply-To: <40904@nixpkgs.nixlore.dev>
References: <40904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40904#issuecomment-390832378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40904&attempt_id=c62a2568-2807-4fec-bc69-2fb2718b1107)

Attempted: autojump, enet, freeciv, gtk2, nvidia-texture-tools, sfml, spidermonkey_38

The following builds were skipped because they don't evaluate on x86_64-linux: wireguard-go

Partial log (click to expand)
```
shrinking /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11/lib/libfreeciv-srv.so.0.0.0
shrinking /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11/bin/freeciv-server
shrinking /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11/bin/freeciv-sdl
shrinking /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11/bin/freeciv-manual
shrinking /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11/bin/freeciv-mp-cli
gzipping man pages under /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11/share/man/
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11/lib  /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11/bin
patching script interpreter paths in /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11
checking for references to /build in /nix/store/abym5ffw8k8npwdbyp5s1rrrzi28a31c-freeciv-2.5.11...
```
