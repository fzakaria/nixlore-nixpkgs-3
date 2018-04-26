From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11.1 -> 4.12
Date: Thu, 26 Apr 2018 20:15:49 +0000
Message-ID: <39554.c384775071@nixpkgs.nixlore.dev>
In-Reply-To: <39554@nixpkgs.nixlore.dev>
References: <39554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39554#issuecomment-384775071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39554&attempt_id=78b1bdfa-da04-468c-b2a6-013864d7f371)

Attempted: openscad

Partial log (click to expand)
```
     void *interface_cast(QAccessible::InterfaceType t);
           ^~~~~~~~~~~~~~
SciAccessibility.h:80:53: error: expected ')' before 't'
     void *interface_cast(QAccessible::InterfaceType t);
                                                     ^
make: *** [Makefile:988: qsciscintillabase.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/y12hmi8wn3vp7fycpqdqw1dw0g60yix7-qscintilla-qt4-2.10.3.drv' failed with exit code 2
cannot build derivation '/nix/store/622kds06ch2xxa8yzrizsziabdjns8jb-openscad-2015.03-3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/622kds06ch2xxa8yzrizsziabdjns8jb-openscad-2015.03-3.drv' failed
```
