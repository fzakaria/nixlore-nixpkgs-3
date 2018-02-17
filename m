From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2-cutter: init at 1.1(.0), radare2 qt gui
Date: Sat, 17 Feb 2018 10:52:38 +0000
Message-ID: <33198.c366433230@nixpkgs.nixlore.dev>
In-Reply-To: <33198@nixpkgs.nixlore.dev>
References: <33198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33198#issuecomment-366433230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33198&attempt_id=d746a5a4-ae0f-441a-a3a8-c9b5e20e5580)

Partial log (click to expand)
```
/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash: dialogs/AboutDialog.ui: Permission denied
dialogs/CommentsDialog.ui -o ui_CommentsDialog.h
/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash: dialogs/preferences/AsmOptionsWidget.ui: Permission denied
make: *** [Makefile:939: ui_AboutDialog.h] Error 126
make: *** Waiting for unfinished jobs....
make: *** [Makefile:942: ui_AsmOptionsWidget.h] Error 126
/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash: dialogs/CommentsDialog.ui: Permission denied
make: *** [Makefile:945: ui_CommentsDialog.h] Error 126
builder for '/nix/store/iapyd557zc5hg2pdhicq896lvz6z89sl-radare2-cutter-1.1.drv' failed with exit code 2
error: build of '/nix/store/iapyd557zc5hg2pdhicq896lvz6z89sl-radare2-cutter-1.1.drv' failed
```
