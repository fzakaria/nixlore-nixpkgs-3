From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update to Gambit and Gerbil
Date: Wed, 30 May 2018 15:13:36 +0000
Message-ID: <41253.c393200927@nixpkgs.nixlore.dev>
In-Reply-To: <41253@nixpkgs.nixlore.dev>
References: <41253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41253#issuecomment-393200927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41253&attempt_id=c5b0757c-fdce-45b0-b365-4f69eb3cfeb2)

Attempted: gambit, gambit-unstable, gerbil, gerbil-unstable

Partial log (click to expand)
```
gcc -O2 -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_asm.o" -I. -DHAVE_CONFIG_H _asm.c -D___LIBRARY
gcc -Wno-unused -Wno-write-strings -Wdisabled-optimization -O2 -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_ptree2.o" -I. -DHAVE_CONFIG_H _ptree2.c -D___LIBRARY
gcc -O2 -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_prims.o" -I. -DHAVE_CONFIG_H _prims.c -D___LIBRARY
building of '/nix/store/zf4ys83i41b797gfjcw2757b2mkqw0r5-gambit-4.8.9.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qz5454sv20dq0zn9pkzhz4dxxwbijhfa-gerbil-0.12-RELEASE.drv': 1 dependencies couldn't be built
gcc -O2 -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_front.o" -I. -DHAVE_CONFIG_H _front.c -D___LIBRARY
gcc -O2 -Wno-unused -Wno-write-strings -Wdisabled-optimization -fwrapv -fno-strict-aliasing -fno-trapping-math -fno-math-errno -fschedule-insns2 -fmodulo-sched -freschedule-modulo-scheduled-loops -fomit-frame-pointer -fPIC -fno-common   -I"../include" -c -o "_ptree2.o" -I. -DHAVE_CONFIG_H _ptree2.c -D___LIBRARY
building of '/nix/store/12pch8iyzn0gkgjy7485xqnn6ngp7mlz-gambit-unstable-2018-05-30.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nhdqjbax4nbznl8k5fd8ga620v5f23dk-gerbil-unstable-2018-05-12.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/12pch8iyzn0gkgjy7485xqnn6ngp7mlz-gambit-unstable-2018-05-30.drv', '/nix/store/nhdqjbax4nbznl8k5fd8ga620v5f23dk-gerbil-unstable-2018-05-12.drv', '/nix/store/qz5454sv20dq0zn9pkzhz4dxxwbijhfa-gerbil-0.12-RELEASE.drv', '/nix/store/zf4ys83i41b797gfjcw2757b2mkqw0r5-gambit-4.8.9.drv' failed
```
