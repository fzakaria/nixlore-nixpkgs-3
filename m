From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 5.1.0 -> 5.2.0
Date: Fri, 02 Nov 2018 17:07:27 +0000
Message-ID: <49648.c435446826@nixpkgs.nixlore.dev>
In-Reply-To: <49648@nixpkgs.nixlore.dev>
References: <49648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49648#issuecomment-435446826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49648&attempt_id=00430be8-0eaa-4468-81c7-0db31a424456)

Attempted: regextester, notejot, taxi, hashit, spice-up, bookworm, tootle, transporter, aesop, vocal, quilter, nasc, sequeler

The following builds were skipped because they don't evaluate on x86_64-linux: deepin-wm

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/9ic95iyg07maq0naw1dlf20fy1bpcqiz-vocal-2.2.0/bin/com.github.needle-and-thread.vocal
shrinking RPATHs of ELF executables and libraries in /nix/store/9ic95iyg07maq0naw1dlf20fy1bpcqiz-vocal-2.2.0
shrinking /nix/store/9ic95iyg07maq0naw1dlf20fy1bpcqiz-vocal-2.2.0/bin/.com.github.needle-and-thread.vocal-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ic95iyg07maq0naw1dlf20fy1bpcqiz-vocal-2.2.0/bin
patching script interpreter paths in /nix/store/9ic95iyg07maq0naw1dlf20fy1bpcqiz-vocal-2.2.0
checking for references to /build in /nix/store/9ic95iyg07maq0naw1dlf20fy1bpcqiz-vocal-2.2.0...
error: build of '/nix/store/l510iwrli60lkj3zcdznp8i2g9709h2v-Transporter-1.3.3.drv' failed
```
