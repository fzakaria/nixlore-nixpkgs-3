From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.4 -> 2.2.5
Date: Fri, 23 Feb 2018 10:14:59 +0000
Message-ID: <35386.c367967857@nixpkgs.nixlore.dev>
In-Reply-To: <35386@nixpkgs.nixlore.dev>
References: <35386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35386#issuecomment-367967857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35386&attempt_id=0b870cf3-1e98-4ac1-a544-a0d1e72647c8)

Partial log (click to expand)
```
shrinking /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/bin/kbxutil
gzipping man pages under /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/lib  /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/libexec  /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/bin  /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/sbin
patching script interpreter paths in /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5
/nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5...
moving /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/sbin/* to /nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5/bin
/nix/store/vrg3f61alpjalhg8gskz6gc1rzpsysc9-gnupg-2.2.5
```
