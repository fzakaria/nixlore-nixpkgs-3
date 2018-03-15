From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.2 -> 2.6.3
Date: Thu, 15 Mar 2018 04:32:53 +0000
Message-ID: <37065.c373257881@nixpkgs.nixlore.dev>
In-Reply-To: <37065@nixpkgs.nixlore.dev>
References: <37065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37065#issuecomment-373257881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37065&attempt_id=7e3f2c95-6808-482e-b61e-4e0155475ad1)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rwysia4nf45jvx54s1r50kc8v7r3wm9z-lynis-2.6.3
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwysia4nf45jvx54s1r50kc8v7r3wm9z-lynis-2.6.3/bin
patching script interpreter paths in /nix/store/rwysia4nf45jvx54s1r50kc8v7r3wm9z-lynis-2.6.3
/nix/store/rwysia4nf45jvx54s1r50kc8v7r3wm9z-lynis-2.6.3/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/rwysia4nf45jvx54s1r50kc8v7r3wm9z-lynis-2.6.3...
/nix/store/rwysia4nf45jvx54s1r50kc8v7r3wm9z-lynis-2.6.3
```
