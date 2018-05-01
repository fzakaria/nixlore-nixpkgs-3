From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: qt5 support
Date: Tue, 01 May 2018 19:45:27 +0000
Message-ID: <39827.c385769305@nixpkgs.nixlore.dev>
In-Reply-To: <39827@nixpkgs.nixlore.dev>
References: <39827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39827#issuecomment-385769305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39827&attempt_id=f35cc97e-0678-451d-b815-cf19d4f449b5)

Attempted: kid3

Partial log (click to expand)
```
shrinking /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/lib/kid3/plugins/libtaglibmetadata.so
shrinking /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/lib/kid3/plugins/libacoustidimport.so
shrinking /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/lib/kid3/plugins/imports/Kid3/libkid3qml.so
gzipping man pages under /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/lib  /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1/bin
patching script interpreter paths in /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1
checking for references to /build in /nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1...
postPatchMkspecs
/nix/store/3w71cawy1z83n2y1mh54ma4r8nmbvazq-kid3-3.6.1
```
