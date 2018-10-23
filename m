From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2018.02.28 -> 2018.10.17
Date: Tue, 23 Oct 2018 06:54:39 +0000
Message-ID: <48825.c432117810@nixpkgs.nixlore.dev>
In-Reply-To: <48825@nixpkgs.nixlore.dev>
References: <48825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48825#issuecomment-432117810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48825&attempt_id=bccef613-e2c3-4587-9271-c3556f4018b9)

Attempted: live555, vlc

Partial log (click to expand)
```
g++: error: unrecognized command line option '-m64'
make[1]: *** [Makefile:32: H264or5VideoStreamDiscreteFramer.o] Error 1
make[1]: *** [Makefile:32: H265VideoStreamDiscreteFramer.o] Error 1
make[1]: *** [Makefile:32: MPEGVideoStreamParser.o] Error 1
g++: error: unrecognized command line option '-m64'
make[1]: *** [Makefile:32: H265VideoStreamFramer.o] Error 1
make[1]: Leaving directory '/build/live/liveMedia'
make: *** [Makefile:33: all] Error 2
builder for '/nix/store/iy00p4qbd5dcixxbngm6q3kxd8rxaqq4-live555-2018.10.17.drv' failed with exit code 2
error: build of '/nix/store/iy00p4qbd5dcixxbngm6q3kxd8rxaqq4-live555-2018.10.17.drv' failed
```
