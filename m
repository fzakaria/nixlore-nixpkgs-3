From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.2 -> 1.14.3
Date: Tue, 19 Jun 2018 01:51:22 +0000
Message-ID: <42195.c398248846@nixpkgs.nixlore.dev>
In-Reply-To: <42195@nixpkgs.nixlore.dev>
References: <42195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42195#issuecomment-398248846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42195&attempt_id=8ec9e96f-1669-4b6c-a229-dab324a9e001)

Attempted: wesnoth

Partial log (click to expand)
```
/tmp/nix-build-wesnoth-1.14.3.drv-0/wesnoth-1.14.3/src/macosx/SDLMain.mm:38:30: error: use of undeclared identifier 'NSEventModifierFlagCommand'
                if([event modifierFlags] & NSEventModifierFlagCommand)
                                           ^
135 warnings and 3 errors generated.
make[2]: *** [src/CMakeFiles/wesnoth.dir/build.make:76: src/CMakeFiles/wesnoth.dir/macosx/SDLMain.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:296: src/CMakeFiles/wesnoth.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/k99z7vys0cxxiwnxddn1zl3gsn1r7igq-wesnoth-1.14.3.drv' failed with exit code 2
error: build of '/nix/store/k99z7vys0cxxiwnxddn1zl3gsn1r7igq-wesnoth-1.14.3.drv' failed
```
