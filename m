From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add support for CHM, ZIP and markdown files
Date: Wed, 07 Mar 2018 01:41:40 +0000
Message-ID: <36324.c370992564@nixpkgs.nixlore.dev>
In-Reply-To: <36324@nixpkgs.nixlore.dev>
References: <36324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36324#issuecomment-370992564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36324&attempt_id=a441228f-a1dc-42e8-ac1b-73de2f61cde4)

Partial log (click to expand)
```
shrinking /nix/store/8ps6smfrk541z9bprckh47cq58inrndw-okular-17.12.2/lib/qt-5.10/plugins/okular/generators/okularGenerator_fb.so
shrinking /nix/store/8ps6smfrk541z9bprckh47cq58inrndw-okular-17.12.2/lib/qt-5.10/plugins/okular/generators/okularGenerator_ooo.so
shrinking /nix/store/8ps6smfrk541z9bprckh47cq58inrndw-okular-17.12.2/lib/qt-5.10/qml/org/kde/okular/libokularplugin.so
gzipping man pages under /nix/store/8ps6smfrk541z9bprckh47cq58inrndw-okular-17.12.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ps6smfrk541z9bprckh47cq58inrndw-okular-17.12.2/lib  /nix/store/8ps6smfrk541z9bprckh47cq58inrndw-okular-17.12.2/bin 
patching script interpreter paths in /nix/store/8ps6smfrk541z9bprckh47cq58inrndw-okular-17.12.2
checking for references to /tmp/nix-build-okular-17.12.2.drv-0 in /nix/store/8ps6smfrk541z9bprckh47cq58inrndw-okular-17.12.2...
postPatchMkspecs
postPatchMkspecs
```
