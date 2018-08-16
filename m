From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.5 -> 18.6
Date: Thu, 16 Aug 2018 18:41:44 +0000
Message-ID: <45129.c413645326@nixpkgs.nixlore.dev>
In-Reply-To: <45129@nixpkgs.nixlore.dev>
References: <45129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45129#issuecomment-413645326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45129&attempt_id=26aab671-d5d2-4f20-8ec8-0db4182ed9d8)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dlvww88am74brlpylbaa2hp259dva1fz-snd-18.6
shrinking /nix/store/dlvww88am74brlpylbaa2hp259dva1fz-snd-18.6/bin/snd
gzipping man pages under /nix/store/dlvww88am74brlpylbaa2hp259dva1fz-snd-18.6/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dlvww88am74brlpylbaa2hp259dva1fz-snd-18.6/bin
patching script interpreter paths in /nix/store/dlvww88am74brlpylbaa2hp259dva1fz-snd-18.6
checking for references to /build in /nix/store/dlvww88am74brlpylbaa2hp259dva1fz-snd-18.6...
/nix/store/dlvww88am74brlpylbaa2hp259dva1fz-snd-18.6
```
