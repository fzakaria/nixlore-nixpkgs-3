From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptlib: fix build
Date: Sun, 25 Mar 2018 16:30:48 +0000
Message-ID: <37772.c375983520@nixpkgs.nixlore.dev>
In-Reply-To: <37772@nixpkgs.nixlore.dev>
References: <37772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37772#issuecomment-375983520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37772&attempt_id=2dedfd99-8849-4c84-a825-465f937216f9)

Attempted: opal

Partial log (click to expand)
```
make[3]: *** [/build/opal-3.10.10/plugins/plugin-inc.mak:67: /build/opal-3.10.10/plugins/../lib_linux_x86_64/plugins/h263_ffmpeg/mpi.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/opal-3.10.10/plugins/video/H.263-1998'
make[2]: *** [Makefile:6: all] Error 2
make[2]: Leaving directory '/build/opal-3.10.10/plugins'
make[1]: *** [Makefile:578: subdirs] Error 2
make[1]: Leaving directory '/build/opal-3.10.10'
make: *** [Makefile:728: opt] Error 2
builder for '/nix/store/avc8wi5jh2ypdj9x22rjqdqxryihaig7-opal-3.10.10.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/avc8wi5jh2ypdj9x22rjqdqxryihaig7-opal-3.10.10.drv' failed
```
