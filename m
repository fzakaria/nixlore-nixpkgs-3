From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmediathekview: init at 2017-04-16
Date: Sat, 03 Feb 2018 22:25:18 +0000
Message-ID: <34566.c362859809@nixpkgs.nixlore.dev>
In-Reply-To: <34566@nixpkgs.nixlore.dev>
References: <34566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34566#issuecomment-362859809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34566&attempt_id=0a169ec5-960c-47b6-99cb-a0ece1006e7e)

Partial log (click to expand)
```
make: *** [Makefile:522: moc_settings.o] Error 1
g++: fatal error: no input files
compilation terminated.
make: *** [Makefile:525: moc_database.o] Error 1
g++: error: moc_application.cpp: No such file or directory
g++: fatal error: no input files
compilation terminated.
make: *** [Makefile:543: moc_application.o] Error 1
builder for '/nix/store/z064bqkj54dysi6r5cf9n9r78k5dm1cj-QMediathekView-2017-04-16.drv' failed with exit code 2
error: build of '/nix/store/z064bqkj54dysi6r5cf9n9r78k5dm1cj-QMediathekView-2017-04-16.drv' failed
```
