From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pommed_light: 1.50lw -> 1.51lw
Date: Sun, 18 Mar 2018 15:08:02 +0000
Message-ID: <37321.c374006564@nixpkgs.nixlore.dev>
In-Reply-To: <37321@nixpkgs.nixlore.dev>
References: <37321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37321#issuecomment-374006564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37321&attempt_id=62a3887a-ab86-4493-a451-9da0445df2e1)

Attempted: pommed_light

Partial log (click to expand)
```
gcc -g -O2 -Wall  -I/nix/store/g5gqrmz6521r1jqcnlnx42zbwqaqhrwp-alsa-lib-1.1.5-dev/include -I/nix/store/g5gqrmz6521r1jqcnlnx42zbwqaqhrwp-alsa-lib-1.1.5-dev/include/alsa -I/nix/store/pyh2bgnf5hm4m5bjcp5ihf4gzdgli8x1-audiofile-0.3.6/include -I/nix/store/fs1qhvq55mxf46jflj8mzm87sidnmjcw-confuse-2.7/include  -I/nix/store/0p16yapigagqly3iqxxi15k2824i8v5p-pciutils-3.5.6/include   -c -o mactel/x1600_backlight.o mactel/x1600_backlight.c
mactel/x1600_backlight.c:27:10: fatal error: sys/io.h: No such file or directory
 #include <sys/io.h>
          ^~~~~~~~~~
compilation terminated.
make[1]: *** [<builtin>: mactel/x1600_backlight.o] Error 1
make[1]: Leaving directory '/build/pommed-light-1.51lw/pommed'
make: *** [Makefile:8: pommed] Error 2
builder for '/nix/store/x5ky6qa4i10xl7jzmiy9rlzyflrdz9jf-pommed-light-1.51lw.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/x5ky6qa4i10xl7jzmiy9rlzyflrdz9jf-pommed-light-1.51lw.drv' failed
```
