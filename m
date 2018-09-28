From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.2.0 -> 0.2.1
Date: Fri, 28 Sep 2018 21:06:58 +0000
Message-ID: <47037.c425566276@nixpkgs.nixlore.dev>
In-Reply-To: <47037@nixpkgs.nixlore.dev>
References: <47037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47037#issuecomment-425566276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47037&attempt_id=7161b62d-fb70-4183-8feb-95e997f3b425)

Attempted: openshot-qt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/iakpw3xkqizhjfg4l0ksckmci35mmwbz-openshot-qt-2.4.2/bin/openshot-qt
shrinking RPATHs of ELF executables and libraries in /nix/store/iakpw3xkqizhjfg4l0ksckmci35mmwbz-openshot-qt-2.4.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iakpw3xkqizhjfg4l0ksckmci35mmwbz-openshot-qt-2.4.2/lib  /nix/store/iakpw3xkqizhjfg4l0ksckmci35mmwbz-openshot-qt-2.4.2/bin
patching script interpreter paths in /nix/store/iakpw3xkqizhjfg4l0ksckmci35mmwbz-openshot-qt-2.4.2
checking for references to /build in /nix/store/iakpw3xkqizhjfg4l0ksckmci35mmwbz-openshot-qt-2.4.2...
wrapping `/nix/store/iakpw3xkqizhjfg4l0ksckmci35mmwbz-openshot-qt-2.4.2/bin/.openshot-qt-wrapped'...
postPatchMkspecs
```
