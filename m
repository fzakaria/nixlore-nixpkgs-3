From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgear: 2017.3.1 -> 2018.1.1
Date: Fri, 13 Apr 2018 09:48:15 +0000
Message-ID: <38891.c381084906@nixpkgs.nixlore.dev>
In-Reply-To: <38891@nixpkgs.nixlore.dev>
References: <38891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38891#issuecomment-381084906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38891&attempt_id=ae84e537-5784-4c86-afe3-3e6c034831b3)

Attempted: flightgear

Partial log (click to expand)
```
[ 53%] Building CXX object src/Main/CMakeFiles/fgfs.dir/__/Autopilot/digitalfilter.cxx.o
[ 53%] Building CXX object src/Main/CMakeFiles/fgfs.dir/__/Autopilot/flipflop.cxx.o
[ 53%] Building CXX object src/Main/CMakeFiles/fgfs.dir/__/Autopilot/inputvalue.cxx.o
[ 53%] Building CXX object src/Main/CMakeFiles/fgfs.dir/__/Autopilot/logic.cxx.o
make[2]: *** [src/Main/CMakeFiles/fgfs.dir/build.make:1271: src/Main/CMakeFiles/fgfs.dir/__/Canvas/gui_mgr.cxx.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:3082: src/Main/CMakeFiles/fgfs.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/23n3mpshg9nndq8wq12pyflp7yl5ad6c-flightgear-2017.3.1.drv' failed with exit code 2
error: build of '/nix/store/23n3mpshg9nndq8wq12pyflp7yl5ad6c-flightgear-2017.3.1.drv' failed
```
