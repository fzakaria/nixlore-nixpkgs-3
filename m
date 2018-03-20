From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.back: 0.25.0 -> 0.26.2
Date: Tue, 20 Mar 2018 09:53:10 +0000
Message-ID: <37425.c374537406@nixpkgs.nixlore.dev>
In-Reply-To: <37425@nixpkgs.nixlore.dev>
References: <37425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37425#issuecomment-374537406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37425&attempt_id=0539be54-cae5-4d6f-8a63-ca70f178d016)

Attempted: gnustep.back

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6ns99lx6wlzk5rkv8g73ydr11rjayw0f-gnustep-back-0.26.2
shrinking /nix/store/6ns99lx6wlzk5rkv8g73ydr11rjayw0f-gnustep-back-0.26.2/bin/.gpbs-wrapped
shrinking /nix/store/6ns99lx6wlzk5rkv8g73ydr11rjayw0f-gnustep-back-0.26.2/lib/GNUstep/Bundles/libgnustep-back-026.bundle/libgnustep-back-026
gzipping man pages under /nix/store/6ns99lx6wlzk5rkv8g73ydr11rjayw0f-gnustep-back-0.26.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ns99lx6wlzk5rkv8g73ydr11rjayw0f-gnustep-back-0.26.2/lib  /nix/store/6ns99lx6wlzk5rkv8g73ydr11rjayw0f-gnustep-back-0.26.2/bin
patching script interpreter paths in /nix/store/6ns99lx6wlzk5rkv8g73ydr11rjayw0f-gnustep-back-0.26.2
checking for references to /tmp/nix-build-gnustep-back-0.26.2.drv-0 in /nix/store/6ns99lx6wlzk5rkv8g73ydr11rjayw0f-gnustep-back-0.26.2...
```
