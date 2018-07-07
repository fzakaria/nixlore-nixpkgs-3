From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshot-qt: 2.4.1 -> 2.4.2
Date: Sat, 07 Jul 2018 23:17:55 +0000
Message-ID: <42970.c403249072@nixpkgs.nixlore.dev>
In-Reply-To: <42970@nixpkgs.nixlore.dev>
References: <42970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42970#issuecomment-403249072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42970&attempt_id=1c8f3132-096e-46c6-b132-382da1bec04e)

Attempted: openshot-qt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/rk5dsbqysk8ynwg6ap5xys0fxcji5d5g-openshot-qt-2.4.2/bin/openshot-qt
shrinking RPATHs of ELF executables and libraries in /nix/store/rk5dsbqysk8ynwg6ap5xys0fxcji5d5g-openshot-qt-2.4.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rk5dsbqysk8ynwg6ap5xys0fxcji5d5g-openshot-qt-2.4.2/lib  /nix/store/rk5dsbqysk8ynwg6ap5xys0fxcji5d5g-openshot-qt-2.4.2/bin
patching script interpreter paths in /nix/store/rk5dsbqysk8ynwg6ap5xys0fxcji5d5g-openshot-qt-2.4.2
checking for references to /build in /nix/store/rk5dsbqysk8ynwg6ap5xys0fxcji5d5g-openshot-qt-2.4.2...
wrapping `/nix/store/rk5dsbqysk8ynwg6ap5xys0fxcji5d5g-openshot-qt-2.4.2/bin/.openshot-qt-wrapped'...
postPatchMkspecs
```
