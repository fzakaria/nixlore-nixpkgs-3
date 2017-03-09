From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psi-plus: init at 0.16.572.639
Date: Thu, 09 Mar 2017 10:14:32 +0000
Message-ID: <23597.c285311144@nixpkgs.nixlore.dev>
In-Reply-To: <23597@nixpkgs.nixlore.dev>
References: <23597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23597#issuecomment-285311144
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a build error, when compiling this package:

```
Scanning dependencies of target whiteboarding
[ 24%] Building CXX object src/whiteboarding/CMakeFiles/whiteboarding.dir/moc_wbdlg.cpp.o
In file included from /tmp/nix-build-psi-plus-0.16.572.639.drv-0/psi-plus-snapshots-0.16.572.639-src/src/psiaccount.h:39:0,
                 from /tmp/nix-build-psi-plus-0.16.572.639.drv-0/psi-plus-snapshots-0.16.572.639-src/build/src/whiteboarding/../../../src/whiteboarding/../sxe/sxesession.h:33,
                 from /tmp/nix-build-psi-plus-0.16.572.639.drv-0/psi-plus-snapshots-0.16.572.639-src/build/src/whiteboarding/../../../src/whiteboarding/wbwidget.h:25,
                 from /tmp/nix-build-psi-plus-0.16.572.639.drv-0/psi-plus-snapshots-0.16.572.639-src/build/src/whiteboarding/../../../src/whiteboarding/wbdlg.h:42,
                 from /tmp/nix-build-psi-plus-0.16.572.639.drv-0/psi-plus-snapshots-0.16.572.639-src/build/src/whiteboarding/moc_wbdlg.cpp:9:
/tmp/nix-build-psi-plus-0.16.572.639.drv-0/psi-plus-snapshots-0.16.572.639-src/src/mucjoindlg.h:26:24: fatal error: ui_mucjoin.h: No such file or directory
compilation terminated.
make[2]: *** [src/whiteboarding/CMakeFiles/whiteboarding.dir/build.make:83: src/whiteboarding/CMakeFiles/whiteboarding.dir/moc_wbdlg.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1265: src/whiteboarding/CMakeFiles/whiteboarding.dir/all] Error 2
make: *** [Makefile:128: all] Error 2
```
