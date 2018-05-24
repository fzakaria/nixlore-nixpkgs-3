From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.0
Date: Thu, 24 May 2018 23:51:05 +0000
Message-ID: <41062.c391900046@nixpkgs.nixlore.dev>
In-Reply-To: <41062@nixpkgs.nixlore.dev>
References: <41062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41062#issuecomment-391900046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41062&attempt_id=673d1a7a-9d82-4a83-8299-9a8036748019)

Attempted: glm

Partial log (click to expand)
```
                               ^
<command line>:2:9: note: previous definition is here
#define GLM_COMPILER 0
        ^
1 error generated.
make[2]: *** [glm/CMakeFiles/glm_dummy.dir/build.make:87: glm/CMakeFiles/glm_dummy.dir/detail/glm.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:118: glm/CMakeFiles/glm_dummy.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/37apf62w6xlfq4dyj6y8vlzlgq9h8d8l-glm-0.9.9.0.drv' failed with exit code 2
error: build of '/nix/store/37apf62w6xlfq4dyj6y8vlzlgq9h8d8l-glm-0.9.9.0.drv' failed
```
