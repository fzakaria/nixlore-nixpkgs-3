From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libebur128: 1.0.2 -> 1.2.4
Date: Tue, 27 Feb 2018 16:26:36 +0000
Message-ID: <35761.c368937176@nixpkgs.nixlore.dev>
In-Reply-To: <35761@nixpkgs.nixlore.dev>
References: <35761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35761#issuecomment-368937176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35761&attempt_id=3ad37c07-4c25-4cda-9806-59a818c75f3b)

Partial log (click to expand)
```
make[2]: *** [CMakeFiles/groove_static.dir/build.make:111: CMakeFiles/groove_static.dir/groove/file.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 50%] Linking C static library libgrooveplayer.a
[ 50%] Built target grooveplayer_static
make[1]: *** [CMakeFiles/Makefile2:254: CMakeFiles/groove.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:328: CMakeFiles/groove_static.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/ry6n7icaprzkh918girr05r0hwbnk4kb-libgroove-4.3.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ry6n7icaprzkh918girr05r0hwbnk4kb-libgroove-4.3.0.drv' failed
```
