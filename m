From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 0.8 -> 0.8.2
Date: Tue, 27 Feb 2018 03:41:34 +0000
Message-ID: <35733.c368737344@nixpkgs.nixlore.dev>
In-Reply-To: <35733@nixpkgs.nixlore.dev>
References: <35733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35733#issuecomment-368737344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35733&attempt_id=712ab7bd-7267-47ae-9854-beeb1b23342e)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2/lib  /nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2/bin
patching script interpreter paths in /nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2
/nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2/lib/jgmenu/jgmenu-init.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2/lib/jgmenu/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2/bin/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2...
wrapping `/nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2/lib/jgmenu/jgmenu-unity-hack.py'...
wrapping `/nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2/lib/jgmenu/jgmenu-pmenu.py'...
/nix/store/2hvpv1hivfdrj5km8b0n85kd9dilvvpz-jgmenu-0.8.2
```
