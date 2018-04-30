From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: 1.3.28 -> 1.3.29
Date: Mon, 30 Apr 2018 23:38:01 +0000
Message-ID: <39771.c385559975@nixpkgs.nixlore.dev>
In-Reply-To: <39771@nixpkgs.nixlore.dev>
References: <39771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39771#issuecomment-385559975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39771&attempt_id=9f5179e4-0c7a-4c73-9acb-118315f7f68b)

Attempted: graphicsmagick

Partial log (click to expand)
```
shrinking /nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29/lib/libGraphicsMagick.so.3.18.0
gzipping man pages under /nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29/lib  /nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29/bin
patching script interpreter paths in /nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29
/nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29/bin/GraphicsMagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29/bin/GraphicsMagick-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29/bin/GraphicsMagick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29...
/nix/store/05h3rsaimzi6p3v2w4m32hnxlhmrpb6m-graphicsmagick-1.3.29
```
