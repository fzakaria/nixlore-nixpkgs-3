From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtaudio: 4.1.2 -> 5.0.0
Date: Thu, 01 Mar 2018 14:52:32 +0000
Message-ID: <36005.c369616137@nixpkgs.nixlore.dev>
In-Reply-To: <36005@nixpkgs.nixlore.dev>
References: <36005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36005#issuecomment-369616137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36005&attempt_id=b2d7e2d6-2086-41a0-bd26-03dc5d53d8fd)

Partial log (click to expand)
```
                 from /tmp/nix-build-JamomaCore-1.0-beta.1.drv-0/source/Score/library/source/TTTimeProcess.cpp:16:
/nix/store/p85kjy91dfvs4in358zyfxlksvibw0zn-glibc-2.26-131-dev/include/stdlib.h:722:12: note: candidate: int abs(int)
 extern int abs (int __x) __THROW __attribute__ ((__const__)) __wur;
            ^~~
make[2]: *** [Score/library/CMakeFiles/Score.dir/build.make:231: Score/library/CMakeFiles/Score.dir/source/TTTimeProcess.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3786: Score/library/CMakeFiles/Score.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for ‘/nix/store/ibb827s8c81rlmdb95hb4h5ycxbwcas6-JamomaCore-1.0-beta.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/fakzdlhhb8rrc37cmynfqc6ph3fdk3d1-i-score-1.0.0-b31.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/fakzdlhhb8rrc37cmynfqc6ph3fdk3d1-i-score-1.0.0-b31.drv’ failed
```
