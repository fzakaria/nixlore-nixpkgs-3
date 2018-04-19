From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable some imake builds on darwin
Date: Thu, 19 Apr 2018 20:46:47 +0000
Message-ID: <39173.c382875503@nixpkgs.nixlore.dev>
In-Reply-To: <39173@nixpkgs.nixlore.dev>
References: <39173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39173#issuecomment-382875503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39173&attempt_id=77c023ac-f106-4aa8-be2b-a31617d4f639)

Attempted: xskat

Partial log (click to expand)
```
make Makefiles
make: Nothing to be done for 'Makefiles'.
make includes
make: Nothing to be done for 'includes'.
make depend
gccmakedep  --   -I/nix/store/k7vbx090218s9vl3zjvhkz64fw7ir8my-xorg-cf-files-1.0.6/include    -Dlinux -D__amd64__ -D_POSIX_C_SOURCE=199309L                             -D_POSIX_SOURCE -D_XOPEN_SOURCE                                 -D_BSD_SOURCE -D_SVID_SOURCE                                 -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64                                                                   -DFUNCPROTO=15 -DNARROWPROTO   -DDEFAULT_LANGUAGE=\"english\" -DDEFAULT_IRC_SERVER=\"irc.fu-berlin.de\"   -- skat.c ramsch.c null.c bitmaps.c xio.c xdial.c irc.c text.c
building
substitute(): ERROR: file 'makefile' does not exist
builder for '/nix/store/xm7xvrhnh7irbw3as125mxqvz1rr627k-xskat-4.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/xm7xvrhnh7irbw3as125mxqvz1rr627k-xskat-4.0.drv' failed
```
