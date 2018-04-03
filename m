From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] tdesktop: use wrapGAppsHook
Date: Tue, 03 Apr 2018 00:01:01 +0000
Message-ID: <38359.c378085366@nixpkgs.nixlore.dev>
In-Reply-To: <38359@nixpkgs.nixlore.dev>
References: <38359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38359#issuecomment-378085366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38359&attempt_id=cfe7f2b4-4c36-4f2e-bff1-ffde4efe5e39)

Attempted: tdesktop

Partial log (click to expand)
```
Wrapping program /nix/store/hbhnd8y0czmnzznnmzmvjbbn0yc4ywlj-telegram-desktop-1.2.6/bin/telegram-desktop
shrinking RPATHs of ELF executables and libraries in /nix/store/hbhnd8y0czmnzznnmzmvjbbn0yc4ywlj-telegram-desktop-1.2.6
shrinking /nix/store/hbhnd8y0czmnzznnmzmvjbbn0yc4ywlj-telegram-desktop-1.2.6/bin/.telegram-desktop-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbhnd8y0czmnzznnmzmvjbbn0yc4ywlj-telegram-desktop-1.2.6/bin
patching script interpreter paths in /nix/store/hbhnd8y0czmnzznnmzmvjbbn0yc4ywlj-telegram-desktop-1.2.6
checking for references to /build in /nix/store/hbhnd8y0czmnzznnmzmvjbbn0yc4ywlj-telegram-desktop-1.2.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/hbhnd8y0czmnzznnmzmvjbbn0yc4ywlj-telegram-desktop-1.2.6
```
