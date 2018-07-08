From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot-audio: 0.1.5 -> 0.1.6
Date: Sun, 08 Jul 2018 21:56:25 +0000
Message-ID: <42985.c403320253@nixpkgs.nixlore.dev>
In-Reply-To: <42985@nixpkgs.nixlore.dev>
References: <42985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42985#issuecomment-403320253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42985&attempt_id=2f89839a-304a-4765-85ca-11cda9404302)

Attempted: openshot-qt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/x18h8c6g0l9hm3wscylbyivycdpqxdax-openshot-qt-2.4.2/bin/openshot-qt
shrinking RPATHs of ELF executables and libraries in /nix/store/x18h8c6g0l9hm3wscylbyivycdpqxdax-openshot-qt-2.4.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x18h8c6g0l9hm3wscylbyivycdpqxdax-openshot-qt-2.4.2/lib  /nix/store/x18h8c6g0l9hm3wscylbyivycdpqxdax-openshot-qt-2.4.2/bin
patching script interpreter paths in /nix/store/x18h8c6g0l9hm3wscylbyivycdpqxdax-openshot-qt-2.4.2
checking for references to /build in /nix/store/x18h8c6g0l9hm3wscylbyivycdpqxdax-openshot-qt-2.4.2...
wrapping `/nix/store/x18h8c6g0l9hm3wscylbyivycdpqxdax-openshot-qt-2.4.2/bin/.openshot-qt-wrapped'...
postPatchMkspecs
```
