From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneko: init at 1.2.5
Date: Sat, 25 Nov 2017 22:44:02 +0000
Message-ID: <31956.r79012884@nixpkgs.nixlore.dev>
In-Reply-To: <31956@nixpkgs.nixlore.dev>
References: <31956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31956#pullrequestreview-79012884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
configuring
imake -DUseInstalled -I/nix/store/ghd2nq8hqnpyaf1pmrn7vhdxdfyn1a3a-imake-1.0.7/lib/X11/config
building
build flags: SHELL=/nix/store/i6xy9nh39wwzs048hh6fabb2fbqphvya-bash-4.4-p12/bin/bash
/usr/bin/cc -Os -Wall -Wpointer-arith -no-cpp-precomp     -I/nix/store/50w6lwx57mrjwdlapvqfvrzpr94yrl40-xorg-cf-files-1.0.6/include    -D__x86_64__ -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED      -DSHAPE    -c -o oneko.o oneko.c
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
make: *** [<builtin>: oneko.o] Error 1
builder for '/nix/store/7bidxr8nfxy6cibb3q082iiy2h3246hk-oneko-1.2.5.drv' failed with exit code 2
error: build of '/nix/store/7bidxr8nfxy6cibb3q082iiy2h3246hk-oneko-1.2.5.drv' failed on ‘mac1’
error: build of ‘/nix/store/7bidxr8nfxy6cibb3q082iiy2h3246hk-oneko-1.2.5.drv’ failed
```
