From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.2 -> 18.3
Date: Mon, 07 May 2018 03:59:03 +0000
Message-ID: <40061.c386951210@nixpkgs.nixlore.dev>
In-Reply-To: <40061@nixpkgs.nixlore.dev>
References: <40061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40061#issuecomment-386951210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40061&attempt_id=8ddf4a76-409b-4feb-a166-bf494896095d)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/18mdi0m90asngnmnf313bbkpyyzjs96b-snd-18.3
shrinking /nix/store/18mdi0m90asngnmnf313bbkpyyzjs96b-snd-18.3/bin/snd
gzipping man pages under /nix/store/18mdi0m90asngnmnf313bbkpyyzjs96b-snd-18.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/18mdi0m90asngnmnf313bbkpyyzjs96b-snd-18.3/bin
patching script interpreter paths in /nix/store/18mdi0m90asngnmnf313bbkpyyzjs96b-snd-18.3
checking for references to /build in /nix/store/18mdi0m90asngnmnf313bbkpyyzjs96b-snd-18.3...
/nix/store/18mdi0m90asngnmnf313bbkpyyzjs96b-snd-18.3
```
