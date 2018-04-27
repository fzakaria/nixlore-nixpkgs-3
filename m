From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcov: 34 -> 35
Date: Fri, 27 Apr 2018 20:41:02 +0000
Message-ID: <39624.c385088264@nixpkgs.nixlore.dev>
In-Reply-To: <39624@nixpkgs.nixlore.dev>
References: <39624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39624#issuecomment-385088264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39624&attempt_id=0342d4c4-c880-47a9-b125-1bed464b92e1)

Attempted: kcov

Partial log (click to expand)
```
                                                ^~~~~~~~~~~
                                                ADJ_STATUS
make[2]: *** [src/CMakeFiles/kcov.dir/build.make:708: src/CMakeFiles/kcov.dir/engines/ptrace.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:244: src/CMakeFiles/kcov-system-daemon.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:207: src/CMakeFiles/kcov.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/n5p0326sqza7r9y9izwcav7k2i7syvg4-kcov-35.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/n5p0326sqza7r9y9izwcav7k2i7syvg4-kcov-35.drv' failed
```
