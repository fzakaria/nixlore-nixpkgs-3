From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshot-qt: 2.4.1 -> 2.4.2
Date: Wed, 04 Jul 2018 03:29:17 +0000
Message-ID: <42970.c402352800@nixpkgs.nixlore.dev>
In-Reply-To: <42970@nixpkgs.nixlore.dev>
References: <42970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42970#issuecomment-402352800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42970&attempt_id=33c47886-85d1-4d3c-b809-f83d7dc4ac82)

Attempted: openshot-qt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/lspy5cisini1y5hyf4im05z43677rw31-openshot-qt-2.4.2/bin/openshot-qt
shrinking RPATHs of ELF executables and libraries in /nix/store/lspy5cisini1y5hyf4im05z43677rw31-openshot-qt-2.4.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lspy5cisini1y5hyf4im05z43677rw31-openshot-qt-2.4.2/lib  /nix/store/lspy5cisini1y5hyf4im05z43677rw31-openshot-qt-2.4.2/bin
patching script interpreter paths in /nix/store/lspy5cisini1y5hyf4im05z43677rw31-openshot-qt-2.4.2
checking for references to /build in /nix/store/lspy5cisini1y5hyf4im05z43677rw31-openshot-qt-2.4.2...
wrapping `/nix/store/lspy5cisini1y5hyf4im05z43677rw31-openshot-qt-2.4.2/bin/.openshot-qt-wrapped'...
postPatchMkspecs
```
