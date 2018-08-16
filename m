From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pulseeffects, lightdm-gtk-greeter, gxmessage, viking: depend on hicolor-icon-theme
Date: Thu, 16 Aug 2018 01:02:25 +0000
Message-ID: <43633.c413388379@nixpkgs.nixlore.dev>
In-Reply-To: <43633@nixpkgs.nixlore.dev>
References: <43633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43633#issuecomment-413388379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43633&attempt_id=bd5dc402-30eb-4aca-a8c9-64c592f37b58)

Attempted: pulseeffects, gxmessage, viking

The following builds were skipped because they don't evaluate on aarch64-linux: lightdm-gtk-greeter

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c421vs3l9z42n1jaj2y2gwhi3i7zijyg-viking-1.6.2
shrinking /nix/store/c421vs3l9z42n1jaj2y2gwhi3i7zijyg-viking-1.6.2/bin/.viking-wrapped
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c421vs3l9z42n1jaj2y2gwhi3i7zijyg-viking-1.6.2/bin
patching script interpreter paths in /nix/store/c421vs3l9z42n1jaj2y2gwhi3i7zijyg-viking-1.6.2
checking for references to /build in /nix/store/c421vs3l9z42n1jaj2y2gwhi3i7zijyg-viking-1.6.2...
error: build of '/nix/store/y08h7h0rapm4giq6jqix0v9r50x519cy-pulseeffects-4.2.6.drv' failed
```
