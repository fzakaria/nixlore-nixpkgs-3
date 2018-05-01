From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: qt5 support
Date: Tue, 01 May 2018 19:35:43 +0000
Message-ID: <39827.c385766761@nixpkgs.nixlore.dev>
In-Reply-To: <39827@nixpkgs.nixlore.dev>
References: <39827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39827#issuecomment-385766761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39827&attempt_id=71f1a497-14ae-41f9-8252-e0fd00f72a18)

Attempted: kid3

Partial log (click to expand)
```
shrinking /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/lib/kid3/libkid3-gui.so.3.6.1
shrinking /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/bin/kid3-cli
shrinking /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/bin/.kid3-qt-wrapped
gzipping man pages under /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/lib  /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/bin
patching script interpreter paths in /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1
checking for references to /build in /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1...
postPatchMkspecs
/nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1
```
