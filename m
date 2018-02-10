From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmediathekview: set platforms to unix
Date: Sat, 10 Feb 2018 20:43:50 +0000
Message-ID: <34821.c364690593@nixpkgs.nixlore.dev>
In-Reply-To: <34821@nixpkgs.nixlore.dev>
References: <34821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34821#issuecomment-364690593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34821&attempt_id=61a4b314-405f-47f2-8e1f-056cc48cc7e7)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yb8na5dsda6vr4vi7w5db1ynkw7lrlql-QMediathekView-2017-04-16
shrinking /nix/store/yb8na5dsda6vr4vi7w5db1ynkw7lrlql-QMediathekView-2017-04-16/bin/QMediathekView
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yb8na5dsda6vr4vi7w5db1ynkw7lrlql-QMediathekView-2017-04-16/bin
patching script interpreter paths in /nix/store/yb8na5dsda6vr4vi7w5db1ynkw7lrlql-QMediathekView-2017-04-16
checking for references to /build in /nix/store/yb8na5dsda6vr4vi7w5db1ynkw7lrlql-QMediathekView-2017-04-16...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/yb8na5dsda6vr4vi7w5db1ynkw7lrlql-QMediathekView-2017-04-16
```
