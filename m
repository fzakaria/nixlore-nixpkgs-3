From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.20 -> 4.25
Date: Sat, 17 Feb 2018 11:04:24 +0000
Message-ID: <34997.c366433881@nixpkgs.nixlore.dev>
In-Reply-To: <34997@nixpkgs.nixlore.dev>
References: <34997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34997#issuecomment-366433881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34997&attempt_id=25774034-41dd-4ad2-9540-e253c5ef117b)

Partial log (click to expand)
```
The Makefile is generated. Run 'make' to build SoftEther VPN.
no configure script, doing nothing
building
installing
install flags: install
gcc -DNDEBUG -DVPN_SPEED -DUNIX -DUNIX_LINUX -DCPU_64 -D_REENTRANT -DREENTRANT -D_THREAD_SAFE -D_THREADSAFE -DTHREAD_SAFE -DTHREADSAFE -D_FILE_OFFSET_BITS=64 -I./src/ -I./src/Cedar/ -I./src/Mayaqua/ -O2 -fsigned-char -m64 -c src/Mayaqua/Cfg.c -o tmp/objs/Mayaqua/Cfg.o
gcc: error: unrecognized command line option '-m64'
make: *** [Makefile:74: tmp/objs/Mayaqua/Cfg.o] Error 1
builder for '/nix/store/xbmwbk2jciqhwilbbfvmz686ms8aplil-softether-4.25.drv' failed with exit code 2
error: build of '/nix/store/xbmwbk2jciqhwilbbfvmz686ms8aplil-softether-4.25.drv' failed
```
