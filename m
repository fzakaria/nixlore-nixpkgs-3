From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] move texstudio from qt4 to qt5
Date: Sat, 10 Feb 2018 01:00:59 +0000
Message-ID: <34794.c364611628@nixpkgs.nixlore.dev>
In-Reply-To: <34794@nixpkgs.nixlore.dev>
References: <34794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34794#issuecomment-364611628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34794&attempt_id=3ce9db6d-1017-4ad4-a0c1-c14e998ad5a0)

Partial log (click to expand)
```
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: tabdialog.ui: command not found
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: arraydialog.ui: command not found
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: letterdialog.ui: command not found
make: *** [Makefile:2528: .ui/ui_letterdialog.h] Error 127
make: *** [Makefile:2522: .ui/ui_arraydialog.h] Error 127
make: *** [Makefile:2525: .ui/ui_tabdialog.h] Error 127
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: quickdocumentdialog.ui: command not found
make: *** [Makefile:2531: .ui/ui_quickdocumentdialog.h] Error 127
builder for '/nix/store/6slmgjqczg5bym7vn4zndmsgxfxpjw0r-texstudio-2.12.6.drv' failed with exit code 2
error: build of '/nix/store/6slmgjqczg5bym7vn4zndmsgxfxpjw0r-texstudio-2.12.6.drv' failed
```
