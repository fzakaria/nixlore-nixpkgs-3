From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbcomp: 1.4.0 -> 1.4.2
Date: Mon, 16 Jul 2018 08:40:27 +0000
Message-ID: <43589.c405181125@nixpkgs.nixlore.dev>
In-Reply-To: <43589@nixpkgs.nixlore.dev>
References: <43589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43589#issuecomment-405181125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43589&attempt_id=28138f75-e5b1-4df5-97d5-e84ec51314b0)

Attempted: xorg.xkbcomp

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2iahxr4wmz24x0g2633ww7x9d4bpl6r4-xkbcomp-1.4.2
shrinking /nix/store/2iahxr4wmz24x0g2633ww7x9d4bpl6r4-xkbcomp-1.4.2/bin/xkbcomp
gzipping man pages under /nix/store/2iahxr4wmz24x0g2633ww7x9d4bpl6r4-xkbcomp-1.4.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2iahxr4wmz24x0g2633ww7x9d4bpl6r4-xkbcomp-1.4.2/lib  /nix/store/2iahxr4wmz24x0g2633ww7x9d4bpl6r4-xkbcomp-1.4.2/bin
patching script interpreter paths in /nix/store/2iahxr4wmz24x0g2633ww7x9d4bpl6r4-xkbcomp-1.4.2
checking for references to /build in /nix/store/2iahxr4wmz24x0g2633ww7x9d4bpl6r4-xkbcomp-1.4.2...
/nix/store/2iahxr4wmz24x0g2633ww7x9d4bpl6r4-xkbcomp-1.4.2
```
