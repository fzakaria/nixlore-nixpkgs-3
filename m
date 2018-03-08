From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmc2 : init at 0.195
Date: Thu, 08 Mar 2018 20:24:03 +0000
Message-ID: <35057.c371612775@nixpkgs.nixlore.dev>
In-Reply-To: <35057@nixpkgs.nixlore.dev>
References: <35057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35057#issuecomment-371612775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35057&attempt_id=6fccfe14-97cc-479e-8ea9-5c397244159b)

Partial log (click to expand)
```
                 from qmc2main.cpp:43:
joystick.h:11:10: fatal error: SDL.h: No such file or directory
 #include <SDL.h>
          ^~~~~~~
compilation terminated.
make[1]: *** [Makefile.qmake:2888: qmc2main.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-qmc2-0.195.drv-0/qmc2'
make: *** [Makefile:1043: qmc2-bin] Error 2
builder for ‘/nix/store/hqzqvpdj7yq51719zqm8ik5iifzfnbap-qmc2-0.195.drv’ failed with exit code 2
error: build of ‘/nix/store/hqzqvpdj7yq51719zqm8ik5iifzfnbap-qmc2-0.195.drv’ failed
```
