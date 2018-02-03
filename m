From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmediathekview: init at 2017-04-16
Date: Sat, 03 Feb 2018 22:38:24 +0000
Message-ID: <34566.c362861147@nixpkgs.nixlore.dev>
In-Reply-To: <34566@nixpkgs.nixlore.dev>
References: <34566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34566#issuecomment-362861147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34566&attempt_id=78f08906-0f54-43f3-9681-1a8de97c939a)

Partial log (click to expand)
```
make: *** [Makefile:540: moc_settingsdialog.o] Error 1
g++: fatal error: no input files
compilation terminated.
make: *** [Makefile:543: moc_application.o] Error 1
g++: error: moc_mainwindow.cpp: No such file or directory
g++: fatal error: no input files
compilation terminated.
make: *** [Makefile:534: moc_mainwindow.o] Error 1
builder for '/nix/store/z064bqkj54dysi6r5cf9n9r78k5dm1cj-QMediathekView-2017-04-16.drv' failed with exit code 2
error: build of '/nix/store/z064bqkj54dysi6r5cf9n9r78k5dm1cj-QMediathekView-2017-04-16.drv' failed
```
