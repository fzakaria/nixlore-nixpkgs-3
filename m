From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.28 -> 0.29
Date: Sat, 31 Mar 2018 13:39:58 +0000
Message-ID: <38212.c377693801@nixpkgs.nixlore.dev>
In-Reply-To: <38212@nixpkgs.nixlore.dev>
References: <38212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38212#issuecomment-377693801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38212&attempt_id=3dfbe22b-c814-47c2-a635-27ef6a0ba1c3)

Attempted: libwacom

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m04gnx96ngv26da5bgkcz0bf0h430ik2-libwacom-0.29
shrinking /nix/store/m04gnx96ngv26da5bgkcz0bf0h430ik2-libwacom-0.29/bin/libwacom-list-local-devices
shrinking /nix/store/m04gnx96ngv26da5bgkcz0bf0h430ik2-libwacom-0.29/lib/libwacom.so.2.6.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m04gnx96ngv26da5bgkcz0bf0h430ik2-libwacom-0.29/lib  /nix/store/m04gnx96ngv26da5bgkcz0bf0h430ik2-libwacom-0.29/bin
patching script interpreter paths in /nix/store/m04gnx96ngv26da5bgkcz0bf0h430ik2-libwacom-0.29
checking for references to /build in /nix/store/m04gnx96ngv26da5bgkcz0bf0h430ik2-libwacom-0.29...
/nix/store/m04gnx96ngv26da5bgkcz0bf0h430ik2-libwacom-0.29
```
