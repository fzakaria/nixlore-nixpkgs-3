From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79a -> 2.79b
Date: Sun, 25 Mar 2018 19:04:23 +0000
Message-ID: <37782.c375994744@nixpkgs.nixlore.dev>
In-Reply-To: <37782@nixpkgs.nixlore.dev>
References: <37782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37782#issuecomment-375994744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37782&attempt_id=655e1f29-6e5d-40d1-8886-805260543e4d)

Attempted: blender

Partial log (click to expand)
```
-- Installing: /nix/store/v357w3cwwln6lprqr3xss3jvgpp9gsm8-blender-2.79b/bin/blenderplayer
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v357w3cwwln6lprqr3xss3jvgpp9gsm8-blender-2.79b
shrinking /nix/store/v357w3cwwln6lprqr3xss3jvgpp9gsm8-blender-2.79b/bin/blender
shrinking /nix/store/v357w3cwwln6lprqr3xss3jvgpp9gsm8-blender-2.79b/bin/blenderplayer
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v357w3cwwln6lprqr3xss3jvgpp9gsm8-blender-2.79b/bin 
patching script interpreter paths in /nix/store/v357w3cwwln6lprqr3xss3jvgpp9gsm8-blender-2.79b
/nix/store/v357w3cwwln6lprqr3xss3jvgpp9gsm8-blender-2.79b/bin/blender-thumbnailer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/j5y22npm45r5clhr4csgl6r6sgsrd1v2-python3-3.5.5/bin/python3"
checking for references to /tmp/nix-build-blender-2.79b.drv-0 in /nix/store/v357w3cwwln6lprqr3xss3jvgpp9gsm8-blender-2.79b...
```
