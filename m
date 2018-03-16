From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: 3.10.2 -> 3.10.3
Date: Fri, 16 Mar 2018 09:40:49 +0000
Message-ID: <37162.c373656879@nixpkgs.nixlore.dev>
In-Reply-To: <37162@nixpkgs.nixlore.dev>
References: <37162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37162#issuecomment-373656879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37162&attempt_id=94aeb134-4c1e-4941-aa13-3959e148e9ce)

Attempted: atlas

Partial log (click to expand)
```
/nix/store/4gcc: error: unrecognized command line option '-mips4'
gcc: error: unrecognized command line option '-mips4'
gcc: error: unrecognized command line option '-mvsx'; did you mean '-madx'?
gcc: error: unrecognized command line option '-mfpu=vfpv3'
r5kszyy0iirc5agfah45lvz7mnnsrb4-gcc-wrapper-7.3.0/bin/gcc -O -fomit-frame-pointer -msse3 -m64 -m64  -x c                  -mips4  -c -DATL_BETA=1 FlagCheck.c
/nix/store/4r5kszyy0iirc5agfah45lvz7mnnsrb4-gcc-wrapper-7.3.0/bin/gcc -O -fomit-frame-pointer -msse3 -m64 -m64  -x c                  -mips4  -c -DATL_BETA=1 FlagCheck.c
/nix/store/4r5kszyy0iirc5agfah45lvz7mnnsrb4-gcc-wrapper-7.3.0/bin/gcc -O -fomit-frame-pointer -msse3 -m64 -m64  -x c                   -c -DATL_BETA=1 FlagCheck.c
/nix/store/4r5kszyy0iirc5agfah45lvz7mnnsrb4-gcc-wrapper-7.3.0/bin/gcc -O -fomit-frame-pointer -msse3 -m64 -m64  -O3 -mvsx  -c -DATL_BETA=1 FlagCheck.c
building of '/nix/store/zm4mq83nbrnnnr66md39d1j6r3gpvvc2-atlas-3.10.3.drv' timed out after 3600 seconds
error: build of '/nix/store/zm4mq83nbrnnnr66md39d1j6r3gpvvc2-atlas-3.10.3.drv' failed
```
