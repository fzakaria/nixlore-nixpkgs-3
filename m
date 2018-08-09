From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: Add darwin support
Date: Thu, 09 Aug 2018 19:49:50 +0000
Message-ID: <44829.c411875806@nixpkgs.nixlore.dev>
In-Reply-To: <44829@nixpkgs.nixlore.dev>
References: <44829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44829#issuecomment-411875806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44829&attempt_id=a96f4719-9dce-4027-84a2-bdc0a347627d)

Attempted: palp

Partial log (click to expand)
```
                                                      ^
1 warning generated.
cc -O3 -g -W -Wall -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -o mori.x mori.o Coord.o Rat.o Vertex.o Polynf.o MoriCone.o SingularInput.o LG.o
running tests
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/slldys7n0h1nbdr00q3mqxhacvl3ryfc-palp-6d-2.1/bin
patching script interpreter paths in /nix/store/slldys7n0h1nbdr00q3mqxhacvl3ryfc-palp-6d-2.1
/nix/store/slldys7n0h1nbdr00q3mqxhacvl3ryfc-palp-6d-2.1
```
