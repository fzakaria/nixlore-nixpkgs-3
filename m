From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmc2 : init at 0.195
Date: Thu, 08 Mar 2018 20:24:42 +0000
Message-ID: <35057.c371612945@nixpkgs.nixlore.dev>
In-Reply-To: <35057@nixpkgs.nixlore.dev>
References: <35057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35057#issuecomment-371612945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35057&attempt_id=2b37999c-a7be-4de1-bb5a-f98eee74f13c)

Partial log (click to expand)
```
                 from qmc2main.cpp:43:
joystick.h:11:10: fatal error: SDL.h: No such file or directory
 #include <SDL.h>
          ^~~~~~~
compilation terminated.
make[1]: *** [Makefile.qmake:2888: qmc2main.o] Error 1
make[1]: Leaving directory '/build/qmc2'
make: *** [Makefile:1043: qmc2-bin] Error 2
builder for '/nix/store/gvn1z007pmcm3lkn1jpkx8n2q4sckljz-qmc2-0.195.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/gvn1z007pmcm3lkn1jpkx8n2q4sckljz-qmc2-0.195.drv' failed
```
