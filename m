From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2018.02.28 -> 2018.10.17
Date: Mon, 22 Oct 2018 23:48:32 +0000
Message-ID: <48825.c432031308@nixpkgs.nixlore.dev>
In-Reply-To: <48825@nixpkgs.nixlore.dev>
References: <48825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48825#issuecomment-432031308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48825&attempt_id=7d62f15d-b4a8-449c-bca4-d25ffd071927)

Attempted: live555

Partial log (click to expand)
```
make[1]: *** [Makefile:33: Media.o] Error 127
make[1]: *** Waiting for unfinished jobs....
/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash: arm-elf-g++: command not found
make[1]: *** [Makefile:33: MediaSource.o] Error 127
/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash: arm-elf-g++: command not found
make[1]: *** [Makefile:33: FramedSource.o] Error 127
make[1]: Leaving directory '/build/live/liveMedia'
make: *** [Makefile:34: all] Error 2
builder for '/nix/store/9wvx70c2pfjbszqfxl0jsxn9jpwhdal2-live555-2018.10.17.drv' failed with exit code 2
error: build of '/nix/store/9wvx70c2pfjbszqfxl0jsxn9jpwhdal2-live555-2018.10.17.drv' failed
```
