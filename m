From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] move texstudio from qt4 to qt5
Date: Sat, 10 Feb 2018 19:21:13 +0000
Message-ID: <34794.c364682239@nixpkgs.nixlore.dev>
In-Reply-To: <34794@nixpkgs.nixlore.dev>
References: <34794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34794#issuecomment-364682239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34794&attempt_id=9f12d7dd-bb56-42b7-a357-a5558affe27d)

Partial log (click to expand)
```
tabbingdialog.ui -o .ui/ui_tabbingdialog.h
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: filechooser.ui: command not found
make: *** [Makefile:2513: .ui/ui_filechooser.h] Error 127
make: *** Waiting for unfinished jobs....
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: insertgraphics.ui: command not found
make: *** [Makefile:2516: .ui/ui_insertgraphics.h] Error 127
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: tabbingdialog.ui: command not found
make: *** [Makefile:2519: .ui/ui_tabbingdialog.h] Error 127
builder for '/nix/store/6slmgjqczg5bym7vn4zndmsgxfxpjw0r-texstudio-2.12.6.drv' failed with exit code 2
error: build of '/nix/store/6slmgjqczg5bym7vn4zndmsgxfxpjw0r-texstudio-2.12.6.drv' failed
```
