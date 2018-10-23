From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2018.02.28 -> 2018.10.17
Date: Tue, 23 Oct 2018 05:03:09 +0000
Message-ID: <48825.c432093176@nixpkgs.nixlore.dev>
In-Reply-To: <48825@nixpkgs.nixlore.dev>
References: <48825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48825#issuecomment-432093176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48825&attempt_id=53f16657-8e21-432a-8b6e-e096d0823306)

Attempted: live555, vlc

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
